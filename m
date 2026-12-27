Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383122;
	b=HknWnsMiTMDCIyY4FoKnXJ1GkNC6AayLkuaqqF6/mWh7Yqc8YZxGvuUdeyxfkYLsiRru
	 zSr+RE3H4XsLql0A/CQxN4Kag5lafT6gA5/7S7255dB6Cw0XQzzfTDyt/PDY3gUm2nVxv
	 mtbYNZHzAG4jq6gf51lqXRdI76wfO5fO/QVwYtYJuy2iEu9TvZhRyw7V05G9DDR8dvNG6
	 Un9yERMN9A1Z8UFmZf9K+7zH6zBa4M/yLQQNeW7u5OREFBQWzRYtwq5Os1ccsEinYLaKA
	 KDUbOjoCfp5wmtxR6jyoV8BJW+qOKC6l77IjbOdiZP16K/gFRY3/5Fc3nithQqefwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
	b=e/Rq+ycR1wd/xz3gZQKmmd6YusaDlCtJZhQCzJmSebRYDlAIRrWFflDE0oj6Ewn0+R90
	 9tnbf70FvJBg4/P8OtSc3HANQzvTcoguS6memuwOBSWd+9/SknOOhK3uNoBePyBeW/dpN
	 xvp1FvjdKs3+Ie2SEuvx+pVxo03nQj6XYPS6N8pOk2P1uAaCJ1D9Oe/Aotg1W4iXj6bXE
	 KjpTqlNcL0XZYHtbyelcAiC9BjFcK21rUSjCPCzN4pSjUnMDBYFQ0arJADX8jH4flEAFd
	 ikM8hFaus+oK7hTpV+m4yK/Ir0CB2sYaGN+jW7b1v9xw9TNxtJoHOyMt0+mPxjziaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zb+XT7aN;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D744606A691
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D744606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zb+XT7aN
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c649bfeb0so511338985a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383121; x=1798987921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
        b=zb+XT7aNgwyvBs8AsVPu7gfTypg01OIvrjg3VXz3bzfpDpllvCSUzYf01uJSYiSzqK
         uF1C10Xf7E4g6X4SeOdwS4kgJftEnKprk+ugNwAkieXgNRxlLAoBpPbA6kquigScOGfd
         aYvTr/ODZGavia9Jk4+51LevKtUPU4h1ABoNvDhjdz1YjKgOFRRbaM7Y+koLhGmWGfLA
         F0P8C+kzESCVN/YUPnfUW5/8GtH0uzNEvKWZeYYTyx2t3zuZD1NcYv3wVQGDCDUusMrK
         vrdXGzCWjcva+2xSvWNFZksog+P3CZTifhwoSd0OUOzM9JqXDgKv7VhW1VbPqCIzRMth
         hrFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383121; x=1798987921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
        b=SxOE9MiPVl8l3rTNH9csEOm3QxqbtbktheGtU1MqfdlpkCAFjlX9dZAm0h2PG8evRE
         5vNbdskJ8wwkwN3mg0OTolR3F4VPXKuuoEnxlyiqVmDWNEzK9+azgYjIXh/KGq5Fg+OO
         xPAZB5PdQiNWnC87bLbaTEB8uxH+/KRBfV5qF2iI23TNOQ17TA02MbOlmLcVUe6Hd9kc
         3XVcRPVdaiSth2qJDCyKhXVJEMN4GLnO1iIBXH44XOzhQikGAWlhq3Ye5oTUtd3bEcF0
         nWDNyvPpnLzE//UnNZP1I0Qa5WFyL1yluutwS3eTDug5a8qbWFn4FJI+ZyD0EbnL3ax8
         qmYA==
X-Forwarded-Encrypted: i=1; AL+hErHEIyxBZkR46tZrZk6xGYEixCkkqMJLA9gHgRDMN2OI21b5kCtZmlvFXCBNItRYQPd0iBv6j5/qlBafUi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVoSMz0ome37h1VDJINxih+2Au9GIyMzq4xWX8YL9L77P7goY/
	v8sHQMR/QBMwkp2yfqod6V/f/o/jAQh3pGpUMy8R/KCXttiPxKcKbNRI
X-Gm-Gg: AZFdTZdmi1foYabWDijti6oKCQiy2cnFNgwGq6R+IEEf3l6rcBB99mI5ZB85PTOVpa5
	wsX+7hAaBkbzVgXUrgtRaPmdFMjHvKfLRunKQW22MGH33UITpQRwX/X87p31tDrkFJqY+7dVe2P
	y2Wh50znV0efvppCtJvpchpxwqZFpW5bHBI3Bw+ANag8UTT9E1pUow38tYDOpxOEcxisnkZGFkg
	6jYfIMX3zfBCxUuW8+cbfyiSAGFmg5vSiryHiaod0IEpJOljJPbByTHyVrKcZbNtCvV5D8hi2DA
	SFPlbGrD+5dUfqOwNrfgqoV2eAFKT4e4V9tbuKsfudh11ljvI/LdyAHTBQNh+EOCR5prRLfxKhL
	pHZFwwAO63/DPUkSevryZrDDjVX5JTdGlepEIRwGcMp3C3bOSKyReYy2ltgUA8Sk0mycZM2fwBF
	ZtVhf6PJgRBe5lGUz8mG9UuDkxpQYsWpHbmF5U01IC58fdQPMsmGrnOsfPgbGEwjwBJbWVsz/X4
	ONqCPYcamxvysf8p/6B0FPJFhLHp6OepCRVlAOCWEQ+ia2GinhG6tqIPKtIkKHkf9QorpLr+xqI
	OCglFlFVT9A+PvJKxw8bigmxMygi7PAt+/GH3Gjle1ZMwqOAMEw1TQiu4mXttVtYcynHiOTS2xS
	4wv3l6mndVjLkVvKBSVDAMRsqVz+yUNmZF7Z1uUWR0kJltNRdQDA=
X-Received: by 2002:a05:620a:3f97:b0:94c:97c2:6e50 with SMTP id af79cd13be357-956292647ffmr3076467585a.2.1798383121169;
        Sun, 27 Dec 2026 06:52:01 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:00 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 4/6] of: Fix NULL pointer dereference when the parent of a node is not in sysfs
Date: Sun, 27 Dec 2026 09:51:53 -0500
Message-ID: <20261227145155.70808-5-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__of_attach_node() ignores a failure of __of_attach_node_sysfs(), so a
node can be in the tree without a directory in sysfs. When a child is
attached to such a node, safe_name() looks up the name of the child in
the directory of the parent, which is NULL:

  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  Call trace:
   kernfs_root+0x5c/0x19c (P)
   kernfs_find_and_get_ns+0x24/0x70
   safe_name+0x5c/0x11c
   __of_attach_node_sysfs+0xbc/0x204
   __of_attach_node+0x150/0x320
   of_attach_node+0xa8/0x108

This was seen on arm64 with failslab failing an allocation in
__of_attach_node_sysfs() when a node is attached with of_attach_node(),
and attaching a child to that node afterwards. An overlay attaches the
nodes that it adds in that order.

Do not add a node to sysfs when its parent is not there.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 8ffa0c61a..7f97e28d0 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -133,6 +133,10 @@ int __of_attach_node_sysfs(struct device_node *np)
 	if (!IS_ENABLED(CONFIG_SYSFS) || !of_kset)
 		return 0;
 
+	/* The parent could not be added to sysfs */
+	if (np->parent && !of_node_is_attached(np->parent))
+		return -ENOENT;
+
 	np->kobj.kset = of_kset;
 	if (!np->parent) {
 		/* Nodes without parents are new top level trees */
-- 
2.47.3

