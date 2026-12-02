Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194876;
	b=W6qLv0T0x2+C+NmKEtqPBjpRYUoS49ATvIDmpoIQ8B7yoXY+f1g0hhiQSa3ch3lkAfSu
	 SQzNq2nQoMR3jpx+vEGnwHHc/U2cS9JWw/6xVXAQZnMDjbZCpCHWeLtZ8cga9klo1M7lL
	 MxoAD83UPqIIx9F2dVte9Oi1Tk3qFISvwtnn73PfuanpZfNwCZw74bMa7eXT5Qb6N4GV9
	 YQnXB7a9kMYdIrFxY+38MQCabzmNIzmVulWnfV1ZAOMvnmlVhijE01pj7CfyT+cQGjqQB
	 /0roYIsuPIiDuKT8YJlRjeeiLJwQcTO6VxVqjAfAZIDum7f7hqfbFXJAbYEXQGwIuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
	b=ASxglq0gu9UoOIuUZSNYJwtnPK93503J2dIOyo+IKDDkCmvX5W/eBPNcR3+2j9i4WQvN
	 jUKBBadpj/1Bn8e+zzxkgb7Q5HR+SYQQu3TpB9d7ClR/NuguZyLwWV6oMzrsZ5TKarOJJ
	 EzxfkQ2byz0M1HK+8kqiUrynFIL12/TgqlmskCUZhII0xY+YgyYCpYzXMaTxZZwXKtyJL
	 cYo/iGBGejjq24p1HgY2OmwVSGgP5apPbkMhi7vuR4Um0sr16+cfDJFzVWbH718mhRRoN
	 QsUNMdsrjl5f3SAL2jIquFUCj/w1rgWaco7RUPC0t9aFiPRM1ZL3oUDkk/DTwx6UIEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157FE606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157FE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so4488573a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194875; x=1796799675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=oSjgYQO35QPvnWaxn8d55BEiC67avDkgHQ0QtxDbLTV9mUqfVk8B0GzMqoN8KmAplw
         4my2Zh5SEbhEI6clvGAzztz7FBAG899NzGY53jWQO9lygpFtfU8uMj3uutlogSPgMhKo
         i0D1H5U4aGIrQrnx0QfMuGg4b08idj1yLAWSF2Ku3GKJ4I7+YslzM2b43U1gdNnIZc1J
         rpWvNKtgx14Z8892Tsu6acGSqZdgtYiD7W8h5hrKaTIrQWrWH1SgXJ0uOFkQgeDWUaww
         TScIeYTZiX7k/P4UYcGVH8L5GefmdmYiPN4LiHxeiIqoDRyCib1We5Bzrm7hbzi870+c
         JpPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194875; x=1796799675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=gXcC1Dxvl6EaO8cBxUbDm8hXvJUkgah80f5PV404qFDQFmaAVFtBadIegz9oipeDHL
         qIB8HNOPkYdZGWAHudy+BZVB/4VNr2r5jrSgTrXqGLjRRs88qoGMkYvOv225iV8Mza59
         bfEJRRXcuSib6ahBo/M9GMAhrbEOfRuH+6+U//oMn/StrzyymG3UwRLrevUG7X3qnonO
         BKC+Lm/+eXmASCbw7Uw3P1tdbTuGdxTrIuPXh+TAa9oBsdhHx+icXkxLnC1ClaTMaEKv
         SAth9fEDwMt7bzWJdtTRyK9yRvYnLf9l3qHgpvA52c9VJsKjM1yDNFrvHzugDCjVqmKn
         /6bw==
X-Forwarded-Encrypted: i=1; AL+hErFlwh6bSU35U3xj+LUufPfb0kj+IdohCHN3zjRsLDqwrDfH2BO/z4eXrG3M7Q9rdowfPz/22VWVf43RUSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Iox9pX7qGmCXLZEuNWV502BLXMMul6w8JrQju+QJnQQWujcwG
	AasweUW0O1W/vBGLb94NIrBH+OSej6PNDzp1jynVOss0vAmMsZEjEQU=
X-Gm-Gg: AZFdTZckHpcBLStGZr2N9+qRRNS1XRW2RPa7LAXFmhRwipSFWrZRj/30pWDt7H7Q/Lf
	beCqi4EcDhMjitze+V/6XFq6S7bQcUVVcwqWiPIxwNNCMpxmrkSKppWA8d1MdIrQDuUDhfIKlmk
	FO0X0Egg2gJdNZeAqG51mbbhpKI0ln1ULvJVQTnMxQjf0UPMrBrb7sWbkDZwYis/TgZnnP5F95b
	KX6O8L26AcDazdP50Raxq1VVxZKkDFkFStwz4Iz+w1S/Gyg5z016O9+0r4dRJKPLKYptXdE0ufP
	BcGy9AcbaQUpfoOC4mg9noPntW2vOPVS3NUhtUYw9H6J1WNOEGjX9ap0ts2nrzFzJsw4ZSxsWht
	auxB+DYJZ3XZ14jUpxCxFQwSgIP60Y9E348dOCaJ61ag9lDE3/MGYzfTg4T2LAZwRVY6IkCpSF8
	gXOJvbnsSrfBDrcUlrE/CgIcH/Rv3b+lvwfceAHQ6pcuNWKfnadkOU5dhMAmt5JEm8ENRlVpzOb
	7hYXDLp9fS3Acx4Zf9zsahF8H9OLo6SdRkBXT/G9+YS2tJKEIOOWYtMEKK8fhaPxtTlZGJKpIOz
	esryWmtPfSIff5D6keTlTJrXbSG9qC1qbmgRpwSZux08x52t5csOK4gTNVdm8lJpY+VB
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39742435a91.24.1796194875008;
        Tue, 01 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45824244a91.14.2026.12.01.23.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] interconnect: imx: Hold a device reference for main NoC QoS
Date: Wed,  2 Dec 2026 15:00:45 +0800
Message-ID: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Updated the commit message. No code changes.

v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/

 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
