Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226084;
	b=dkg9owL51sjn3pdFVt0is25UJhJafKSuf7QuJTu9vTwj5h+doEEVpX2nf5N9C90qEfqD
	 worPhTMz6NqF74PXMMMkey3ucR/7WThdsHmSniOpVY6R/aZAABnZSoRYNufNXMMBpODuX
	 w+bf8uLRQs2eP67GBmkDC4wRDZ3Aooz5EajAhHa69s/GDs7E7kU4iaWZ/mFLiAGnPqggz
	 AYErqVjRofVVsSF4OR7e+Vizu1xF+Dqpe4oypmeU/VXYMJdDxUjbu0o3fMeuMYzTDKu93
	 i0FcSzLqAGLJMfvYgTE4jlwWalHlbWSLFRRfgCYkWlAvwfjfvMMtPeEnzvCSgkBuBfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=Zo/6NfpOeGO2xPtpOeLO/rFlDEL7YXVHweiTjBJB7BGJ9R1hqzqp/JeI062k8odWox9i
	 VyCpZ2rDhPu9ILd0Fiecaow8iLKFb7+PE0N3C/TqUXotC5WeTJtBy9uQG8SHqEQ61iAwh
	 7IDOOK3xjMdwJQsoXuwIO1AuP85fXOlNX0qlEQOoR92UccyyUJa/Z1Ghdge+HejsvyyA5
	 Lm8OajeQn3jig0Y+nxoC2m+Ld0UKdncT9jhclO6RY9S/3CY0v/OnQzeGlA9GXyCmx57PL
	 tDyJMf2QTp1s6/HtUXN+MhnmvzsV7m+WX1t+ZS4LIUBEYs3hPsjlki+rY2f6TdDFsnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C1B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3617779c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:28:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226083; cv=none;
        d=google.com; s=arc-20260327;
        b=QiwkckCz75q8vyyhOXBtE18gTdetPmEanEQj6PsP/6a7hEQftoj7E/UFcMcXmFbu+X
         1JAYh3HyOz9rnSYDziYdTJYUvHwudQpaGmQlE9HSx7wuUjMjuddPfKuTJUIlXkAi4D/o
         BCDfe9NRby+YyHb+2NC0ygY6I1rP/2D1FDr5QEfWZ/NspVKqgpqFdxLNRSzblPS+kNUx
         q8NRu7cHeIXm/ZGeI2WLtuqwvugHW8QV6EZHCsgDu/mTpcS3RMmTvK6c0ZwJbRo9ONr0
         oS01vvO37Pzr+uFUcvq0pD6BxCgGKeeR5VERNZmu3B2mtilfCwoDXwqcex9PYi9CbfRC
         LBXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=tVskosTvfa4t8xgl7C2NOyLYlGwGUrFThhaP806UEuc=;
        b=b0B3Kcry7RhLjHTO2lMo4jHvi4DRmez1YNfuiK28Sr+Cm+0fIahOYA9J2kqxTL23ZC
         QvxD66ro9rT4KTYdiL1GCpCeVZuGIewUuAPq2TXPY7gI6pdN6BhW1QV747InqIFzOecK
         t2kl9CNoVKrr3U1W4aYXxKIUQwaq5jkyYva1BPnoQsZlaqiqq+FT2+6NEO7rVsVSijHJ
         1Nr69E3MjB7gpiCjah6urAi5MltwZIhVUe1I2pV1QN+6KuOgcFK4qy4VVjhl5EjXwgb4
         VDFxRIw+kXsmbs8d9yfAQsmzYLgwYc6jhBxqYGoLIFcZn5pt1lau2olwoHNGlJQj1Exx
         XO+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226083; x=1797830883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=cozIflZMOAWttKPzjzkC/mrQaI/KgAnjg6H7tp0Pfp504o5D+IlfvtRmpCxoOactod
         c88yePDym4lFIZT2+thk0XalWD+V99LmKTnWrlc0DSt9mAnBixmSp7U9oci8bPeg2oNe
         fg1oLSNgOlSCYjwZ8/CQP2r8+WT05nkXsLIpjBstj75JkkVH+6+b++S7QReWvIYXYdTB
         sS9ZkKJDTHpbTzvsxYa0B7qYuGFt+LRw7vgA5TrtRC5JrJI6lVjf2KvHGadVQiAZnUWz
         JSn/UfSNthvyn5o06WhEdUE9ZgKpBwdnwVcPkLnZl9hxrBxEp+IzoVvQGBjbdhyjbNRB
         LPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226083; x=1797830883;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=Ae59jX1sxoVhL/RKq7VSZJ/Ib++yYSHZbD5yv5CIBpW/IAKDKdWmqo1Hn37STHNOt9
         rYXLWs5cQQ7pDdiLOyDK8acj0uEJE9JrtTcBjoYL6crcs3yZxyUp5jGDg5PI28ock9+z
         fR1G16mZCzEMrzKe/h8UizwlqlpggD6AsKQqiTx+HUVGgnsjy74Tz9BPEzb3pr90l+E5
         MhQt7SR6Ozd9k64TROpmKtR3/IW+M9lIHODr0QVHaXAP9LtZWOViY8LtLvSaag4ujc3R
         iJAY2CBUOcdxiZERYOVcPwAgAU40thBvNd+OH8EIwEVRU+XSCdG6sw6BIqnz/NuIKuPb
         B9iA==
X-Forwarded-Encrypted: i=1; AL+hErEsyjOtn+iZH1cICoPBb6GGJOVzp6p84HsS8583BROemZwf05jnIvhTXhpj4BsCzSUGOlgrHjp8LAQNbTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WnAx7YEgBnE6XOB7LqMxtG1Olz4GB60quB/2rSqKmNRDQ8lIp
	PKGB5n7iDQzCNeufaQfm3fvYmE94U543RQ7sMzSIpuwggDOBSJwuX0voHj6w8ckTlsNTY5CFhvw
	Hm4dIB8+LISnIJNNeucF5A49YXM0EiZAc/yVzM8c=
X-Gm-Gg: AZFdTZeOeky4waIAHiizcBMrncW57GbBir0Mtia6ba4g00HBg19rsqslSitsHlTjrRU
	UYjUQKqXaNTeurTfitIo+Uy6oKvpAZNElujpPHOAcnqpJDckliTMyYHUsrXZUpxOm2F5/gxmScT
	teHJyrBopvmjTwymrTPnQkJqM+fgtgiAgv7Qcpcbxi/ZHRZBSPBfQypIPO++WCXNgNimxNTxjs8
	wjpg2LSkaAAwatzsLJvnyoG/gAYDoFFu1NkWlgpd4spqw2z0ltxdLFvar18Nmi3XdZ7t/9AtidD
	tlNn0KaNniEhOI7B6iIhjkXjrTz46+kboFUGaTQbX6tN86hWPfiPaOrao+rCy5LQ/qw86BN6dY2
	4uAYd+DTBgFJGKMI5bUMh5JpgKwgIGmdSNkMnsXVrO8L6R+758CjTOUXYr1+epltIxWQ53pCdBv
	OtsJW+
X-Received: by 2002:a05:7022:b1a2:20b0:1b6:2f81:a99f with SMTP id
 a92af1059eb24-1b62f81b010mr2469320c88.12.1797226083262; Sun, 13 Dec 2026
 21:28:03 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:28:02 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:28:02 -0600
X-Gm-Features: Aa3M54r2gzDEJVr0BZ7tNpX1wQ8OfBnPmIK3QSmHC44tx2-kdFKC-ptCnQSopMU
Message-ID: <CA+TLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
