Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433665;
	b=0NXEdH1f4Gta6ISA3ZkKBykW3phYEHFrP+bQxpAc9XvadF4nJxZ+fLN1vawfjTQcR5ux
	 pM2mbLVOy/ArIAsVo6MF9o4vMANK42fHN1+/Q4QhnQvke4ibhyy/TO7uUdr+vQhaL0VDN
	 1Ux2yNCT2DkD5uHy7ih8gQlAq8klQti71IYHS+BesO02w+kw7fJ+tLIpx/3BkR1QhaY9U
	 z3ftjQI7+eZmp1Eb6PjuHaOs0U+c2tllhrrFdcm0LCtwb06flJmKkf6h0TpHB8jyl5YCM
	 VFomHdJdLmp8BLWM6xcJjgB9M0h5Ni/vPBYi/ONv5sx8LmsxvrfdsWUDwkY3VWQe6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
	b=WwJIUuyjdOPD3Le1YPcPDcxbXAMWHuo3lc0TwO10/sT4rxThgeftPiRafbZmCMmLDDVa
	 jCZqfLgqlNfDTt3SQ1/5NQ+Jq9WSGOcg4R3fwWAhdaI9heyIEJdAY0dvPaTaqepgbIkUy
	 tAfa1iU7SqMhegbf0jhVCqBhIzA4fFFY7CKe6B4Naj0dtr4da5GgGxRZZKCn2aiws6Jy1
	 PiWpoLca0LzxVmADqlHKpdNDLdjUmBGF3b2AfErrNpDGwwodlyBbJARvV2wWKYWm4k6jB
	 RgwtMOVloMzaNK3jspyl3/xBgkYqKq5X3P7hSqenfzKIZecE/EXKIpakJCLQ3TcZvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CB0606A692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CB0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401946eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433663; x=1798038463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=AKw7mLFQ3VPT5bom8knOOLE0EGl8HA2hVVNtrWuXKEHTfYKaYN1jxghrZbJ9m3TsAf
         rNGDmIrnWB4IpqsZl4kS7lqTkslGlBLy6pILOQQ2Up5DqFUEbwl6udTobhPcUBdutmd3
         3o2VC6fKfzKzXjBS8Yk8EnIuRvIb4/UiIrdKyXhGtADQe2/81fwn+tr8c3I7CgZIleFt
         9uIlghniocWzMnsiGaRlPl8mBnTwdYaZ+PPjX0VidmjNXpaZvyu5PM8yFsZ00YpJLWZ5
         oymNAU9kmHXQmAD2Mjix8NR5nzci4pS09YDNw2w6wgJEulvWeCRZHfS2oVy/EUc+oUeH
         HC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433663; x=1798038463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=EdWXLZwBAtEd+8HOi/GnFQmaqFVZlOmKHHwMEs+JSHxKBruSykyShHPiXC4km+P42w
         +T3AlYE25CVIQVK6ovDRjutSW7nTDiLjGeYu/WJkkZVvHn2SwdhHF8OOrwesLJv5j9Mz
         HQpNhvlcT+6vxL03A/F7g0QvOUklCsrXSHcBguN9LO8xNZbRdVFqvOE3aEUDXk1VUgCC
         4buGHiUUc+PikkmJ+seBzOq6HIjNCMCrWxKEz+d7v+3s/kjZ4T+a8RSs7+bfdx0rkT+u
         adJ/HAPBekeEAq9QYCmJhH9V7UkB/+dIWLgX+9JBnnR3LZQlNREpktzUCobNazhr8k/+
         Uglw==
X-Forwarded-Encrypted: i=1; AL+hErHsoOahTRTNcKXxezbnJaJVG+FhuvQOC8xs1Hw9tfxE70LSh4Dh2LpmWKRuupX2CxAoB46GMcS2k9oW16c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKIOW6Tfkx88zfpulMsq1OB/Ibms5G/I4lzfwtAyZu8k+W7Yk9
	UjPZM4txWfYbJzB+71ZYsuD95vu3dP34agLqqlcgVOqXDnWcpR+rRNeW
X-Gm-Gg: AZFdTZdp9a2GdN1eIo0FK7EzCCQaRiOdBlH/Eo5VclkktqoXTnqPYkYPWp0ESpkEv4d
	qE+wzyP8Gt1LREnvT/SknF8VrVlcua3OzESovC5gF5opiLqQ8D6W/qWwvy1AJyVX0Rz064PSMn3
	q7l17LsjoyesoiOqhc/c0sKeo/THKYg6X2xG6u65gIawtX6DDB7j6vFSlg47QBcBzF1PN7alXqH
	lgVR0abTGKKx7GwoP+hwxEK6kbtFmD8DveMfBd9bbPhdn/thIQ6EFipNZ3qOVHQacHNkafv1Ywc
	ECNrkIsjN6Ajw/769oM2ZolxHCnjC5QFqsmfEDGY3/9saZDkxB3S9LUm82bIis7tqiTyU0u6D1R
	N4BbL/GYalOnlGWzjBY1eWGWJW0tjvO1YKrRdwc1nEN3YZBSMhf/f3bXxsCwgP026KT0Elfp5KF
	emb/yCudI8icIaEKL/be+j9HTFY3yl2aYGTPUNdm0lNhGAnypBXmGdbeTNkwClZI9+uag00kej8
	kQWZOkOWqSyZqW3vddDzSh8Ldq502BJhyoeghqcg3jRBVsE7Vl2l4NTBXZSiTqjbu5JvVo9RDFZ
	uN5pqDBp+J2twOMZySOVSWhzIRhXl76ByWjs2hpMsM07BYihn5wtLxFebSwzSo5PTkYtoD6R8wM
	D279IGpTi8OrUIrzJSu5jPceXtIfKhFbh0lHlnyuq+fFsI/rYcIfWFTIgwWY=
X-Received: by 2002:a05:7300:220b:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a543773b8mr4729558eec.10.1797433663401;
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 02/10] filelock: age delegation bloom filters by elapsed time
Date: Wed, 16 Dec 2026 15:07:22 +0000
Message-ID: <20261216150730.96063-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 98bbe5a99d4b..61f33e70c873 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

