Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398999;
	b=VPvG2w47NDVBXts/WZWtw9EkG0oVUFhjEPRurHzcn277UUQnXhWSO+ct/2VQE66fLBQr
	 nGQvJRhkBD0+zHuo78FXLqiV5bVZhIpKkny0AdSgBsl7faLHVl65cKqfHTivR4DWel3r5
	 tl87NeWQELJKhdAEEVdcCZtMHUl9rmt1Z4uS3yjkmgFmG8bjOAWuK09wZmaw4G+Q464+E
	 HZi9rUBbjOsUWDbnFKiUbJjErI2FJCx+8onXuzMQ7tcdJIkgNkjkpVMtLUqIRPj5bHm7A
	 odjPRQbXEANglUdccSHmdZHMB5LnWpZYKowZaPSScuVWbbtYfVNLgrF01v06udTiN6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
	b=z/cD/G3HlCvTi/X3bXygkGwQCJF5SIZI2NPcUdCIHx9wombI1VOQ20o/O6ckGXtmhI9y
	 +5rMSS4ygJ3XMXqHShJS4k6upIuegFLxS/qMU9psmelfvdQiIuwdpPw5FMsX8j0ESJXs3
	 2iJYGmDWSFRX2bKk1Xulym0X9yZXDVaQx5IZMMLP9lcrONuccv25VKyqDhRdWqoFzuefu
	 td6Qng4B5yNWK2/HfjouiF0v5O8D1RsNx/6+8efM6YvgYe1nRcAMZnuFNTD/0Jtklfz4g
	 ltUFalMvysSzTwcBGZ24cWZxachsjTt9U0PZbP9Wvc1FbYgRqfnVZDq5/M8topxQpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DB1606A691
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DB1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so6640615e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398997; x=1797003797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=Hva7vJbTfUhapCGEIkKtgREh/G2lA161aEtBf+B0wD88u8fw80gVWqIG53+3kCxOq1
         cH3/Uvc2kdzT/e7iRNn20hHDFGJl+Ec3dtPSIo7pmOXEzvlpkhxAb0ZTGpR7MUYDURvZ
         kzHUyvYxrt6s4X2t353s0yBQ8XJHJV0aCLeeuzJ9yv7So3se/6Z/q0GMQ0mClRgrIaK8
         Yfhc6zyjVBpgCaMdsVJwVgwP4ZFaKDtZ0H+3rcpSEx8iId0RI0xBnfPW1sr4iSum4qQ7
         YjCRuWj0arzvsspkyl+o85Oy0vJqUL5LbJ7go9xVtqZcMgwE5iAPsbqmqcvDLqmw1FiL
         +0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398997; x=1797003797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=ujicAAIhU9QDUk1cNrD/WtctTouy/HAHN7Rby83Kz+vIXIhURBipemOMgry0T+xCFm
         wC3cFwSbNMzNEmUb1z93eZ7FWcD855Od6V1+0xAiXg+ti1wUinNoCcyjO8HtDlrUMI66
         ORo04XFptfienWma96socKFbbKOpfhMqCpKxMT459CaDLhFgHmJf5NtUFYAtqN4F4F+P
         xXRNdsMWGc97XuPclJZS+0A3ZJx12M7tqmaxkvWlTRw4TUlPBnJutx/tbcd2gMN6a8zA
         jJDdo81CPb3D+I6OJ/37X+qsgEAViT9LIqSuno6VyoQzGQqCP26chbmM/aACqUJzTNDy
         KOUg==
X-Forwarded-Encrypted: i=1; AL+hErGqBBuXRRsJA7+5k2nn+mU+uov+s+Iur4Q0frCybpAvALGZWDOx2Ccp3tH+3+BZxG1+YM6ws4SwJKB3aqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xvFhqj+kw4l7KhThhtZHrGWjufiQ+W5MBYGGhO+yJItT/nR33
	NY3/HcMWm2ShZEJhasBRpftqKrJkxBE8RPqz6hZIT5+T+ipUpjXjE6a9
X-Gm-Gg: AZFdTZces+MzsKPMzAWh6FuDaMVdM0cPl3b3HyypBNFb5WTdX/K37fi+0o5v+ujKvKw
	h3CfwfQPl0dZ97FJRhmg7BNrL+fzHKKudk5z02qUErA7iAiG0SEPCz0LTpQreqD24qGc2XXVbzD
	/YjeuaZpfzPONmtf98ogzZuqqc3CSYeP3sZjx9N/o6d26HQfiGd4vO1p6Y0fKDMdZCzbwteTGlq
	MCGhqSknghaSHHxVCATWRUynohIxiS+/BL+bT1ThOPtfvHLbsMG2hdyeV4LjMHxhzPS2ltcCP5Z
	sOoG8T/i2JlXfVBIYpAQ18PY58cqrhKLB9Bz4LIn5dq4VLWuIUkdoePtX3e9SPVaad0jjsYpF1X
	jdpYNXUuNhCDqEL54oLzu2S11v6JAPjULVeD6tmQrXJ+DbIGcv1aOFWA+tC5S3Me2wE9c6KyUYG
	8qF/S1DyNqGaouj448UtXvQ1XVPlW5NmIfCF5k0/1ZSlZNvoZgyTs29afBuDCab1RPbUzcZhXRK
	KOhS2SuoIn3inxpziWKZ8iIHLFVBhRuU3YZMfl9YsJc1+nPPLSHDrPBwCJrqesMgXHV9jSGD+DZ
	O6xlJOx7TBo92/IZUgMHs77EupwVKzxtdsbHhjheyMe1ymKwuUhH1hD+w5jM
X-Received: by 2002:a05:600c:3543:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bbeb8bd0cdmr48748705e9.27.1796398997458;
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm175742375e9.9.2026.12.04.07.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Lee <l.qing95@gmail.com>
Subject: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 16:43:07 +0100
Message-ID: <20261204154307.178115-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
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

In mtype_add(), reusing a previously deleted slot (!test_bit(i, n->used))
sets deleted = reuse = true and jumps directly to copy_data, incrementing
elements without checking elements >= maxelem. Because a deleted slot was
already decremented from elements when removed, reusing it when the set is
full allows the number of elements to exceed maxelem.

Only select a deleted slot for reuse when elements < maxelem. This also
allows the loop to keep scanning for a timed-out entry in the same bucket
when the set is full. For forceadd when no timed-out entry was found, pick
the first in-use slot with find_first_bit() instead of hardcoding slot 0
(which may be deleted), and fall back to set_full if the bucket has no
in-use entries.

Fixes: 18f84d41d34f ("netfilter: ipset: Introduce RCU locking in hash:* types")
Signed-off-by: Qing Lee <l.qing95@gmail.com>
---
 net/netfilter/ipset/ip_set_hash_gen.h | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 80ca523f3..fe56bf857 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1039,8 +1039,8 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	npos = smp_load_acquire(&n->pos);
 	for (i = 0; i < npos; i++) {
 		if (!test_bit(i, n->used)) {
-			/* Reuse first deleted entry */
-			if (j == -1) {
+			/* Reuse first deleted entry only if set is not full */
+			if (j == -1 && elements < maxelem) {
 				deleted = reuse = true;
 				j = i;
 			}
@@ -1063,8 +1063,11 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 		}
 	}
 	if (reuse || forceadd) {
-		if (j == -1)
-			j = 0;
+		if (j == -1) {
+			j = find_first_bit(n->used, npos);
+			if (j >= npos)
+				goto set_full;
+		}
 		data = ahash_data(n, j, set->dsize);
 		if (!deleted) {
 			mtype_del_cidr_all(set, h, data);
-- 
2.47.3

