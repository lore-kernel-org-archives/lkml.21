Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462911;
	b=FrjViRI9FmqdoCzxc9h7QQkU8fCFRLTpkwIvKiyY9oUWK/AuveTzSCv/WrPK9s7B8e8l
	 Bc0GzmWOBVwtljt8f5a/ClIuzzb0uRJNpRt3T3agySWk9gTIkWnlsuQ2v2mB16DcH3oQR
	 S5US3fxlXLvoIO7hymEI7UnRe4TOzIVKPHFfwhE3WDDyQngTl+F6rRxDZDKG4kYHYqykS
	 VVh+PZIk0p3snACTt9qi1/12xUk6JfJD4Cv/gi7jj7ox7IEs+Lu/TSDVEqjYJSEh5igMo
	 06Y3jgbNSIx3PdJnD9f8G6ItGIvHejNHbIrt/XOzDGTy0vy0bfGc86A9LOYPVI1gtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462911;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t/M6A6CfDIg99lx8fDF+M2SENXUDmfOE+qJgZob5+CI=;
	b=nXYNThsOI33/M1gqr/R50Al2wkNZ75AKanphu+3Ge/GVXU6PbveHgapgba/6mqIDo+1u
	 tw7OD1AMiJ7SzLmdqqAXlbUkeW7Hg1J7oCEli16YVaiKrU25o6OOeRWTXVjeqEM93ZQDv
	 hum6Jz2V2ozeP5bBMQdEUx1wjFaD4aG6E1l1ZwFg+n5UYsrx59OpTXED1cofOsRMq0WV+
	 Fh/7d4pXY6ma2N/7PG6Fx6SMD3VxWf8NqwWpJXu4ogB6gmKi5zSYkb4A/UG+tA2gS1Ats
	 VJ7xAYu0V9UxqFOT4b0npXPtgMXXxF25QskLVv7JnJ8zpNJv5HdQ/70ax1DSvVuSHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=S+OC89td;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84564606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84564606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=S+OC89td
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797462908; x=1797722108;
	bh=t/M6A6CfDIg99lx8fDF+M2SENXUDmfOE+qJgZob5+CI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=S+OC89tdr0fHWGvnoqBaW9rg4LRdkGHqvs1sr5uqIuml8cPYS391hDZCm9jUFOMvU
	 dz5Fa0jVxwGlz5qc+UT4bdGCdtqcRybtig9PK757eJYiG9CTD8vjZM+3wD4qsDvLMv
	 7YN3XFUZh0hQA+31GVJzJFYvBbRbM1pU0uX5fDNzd2FMcjRik2ZFh/N1WsJHgemNIV
	 SlMuoqmLLrah7IQbRAvCwumIfxJe2TZBmLojF7Mq5AhD+L9+VaBEvUcFHTJOkeueQN
	 6NEQmxkyVSU2JmWXeQmWJ3aqj/Ne3l/AodDu7MW3xtb3Zz72Z70gaFrpCS0Hx243po
	 6HcpXJ1FriNWg==
Date: Wed, 16 Dec 2026 23:15:00 +0000
To: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
From: Feng Ning <feng@innora.ai>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 1/3] staging: media: atomisp: use kvmalloc_objs() in make_histogram()
Message-ID: <20261216231438.58998-2-feng@innora.ai>
In-Reply-To: <20261216231438.58998-1-feng@innora.ai>
References: <20261216231438.58998-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 09efd72a96f4a5540d77b87f0156fa7003366f7d
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>

Replace kvmalloc() with multiply with kvmalloc_objs(), which handles
the size multiplication internally with overflow checking, silenting
checkpatch warn.

Signed-off-by: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Feng Ning <feng@innora.ai>
---
 drivers/staging/media/atomisp/pci/sh_css_metrics.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css_metrics.c b/drivers/s=
taging/media/atomisp/pci/sh_css_metrics.c
index edf473dd86ca..90d92ab8d52b 100644
--- a/drivers/staging/media/atomisp/pci/sh_css_metrics.c
+++ b/drivers/staging/media/atomisp/pci/sh_css_metrics.c
@@ -4,6 +4,8 @@
  * Copyright (c) 2015, Intel Corporation.
  */
=20
+#include <linux/slab.h>
+
 #include "assert_support.h"
 #include "sh_css_metrics.h"
=20
@@ -59,16 +61,13 @@ make_histogram(struct sh_css_pc_histogram *histogram, u=
nsigned int length)
 =09=09return;
 =09if (histogram->run)
 =09=09return;
-=09histogram->run =3D kvmalloc(length * sizeof(*histogram->run),
-=09=09=09=09  GFP_KERNEL);
+=09histogram->run =3D kvmalloc_objs(*histogram->run, length);
 =09if (!histogram->run)
 =09=09return;
-=09histogram->stall =3D kvmalloc(length * sizeof(*histogram->stall),
-=09=09=09=09    GFP_KERNEL);
+=09histogram->stall =3D kvmalloc_objs(*histogram->stall, length);
 =09if (!histogram->stall)
 =09=09return;
-=09histogram->msink =3D kvmalloc(length * sizeof(*histogram->msink),
-=09=09=09=09    GFP_KERNEL);
+=09histogram->msink =3D kvmalloc_objs(*histogram->msink, length);
 =09if (!histogram->msink)
 =09=09return;
=20
--=20
2.55.0


