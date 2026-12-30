"""allow packages with unlimited data"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "0013_package_unlimited"
down_revision: Union[str, None] = "0012_drop_advertisements"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.add_column("packages", sa.Column("is_unlimited", sa.Boolean(), nullable=False, server_default=sa.false()))


def downgrade() -> None:
    op.drop_column("packages", "is_unlimited")
