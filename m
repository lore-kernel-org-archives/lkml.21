Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909084;
	b=Fl8yiOhXXxSNmiQbh9qjNG19uagXEGY+snSZQryvbQJpBbz5q1SMuQPt1Jge8vDHG28g
	 a048s7fhOjjWtyc7ahZILV29Mefu+cs9R9/iGPYBnXscUMHj9mGiQr+vHNnFiFb9/Kreu
	 dkM7eTYajTcIZeIOl/Jreg2Q6yrrjB8ok2HVTF/MR3HmjZo5AA9H1BOH4+AzlQPoX0PWF
	 m6gAEfkJ/93OX99j0WWJmjMzvfIQ8Un6VNu42NhPNb8+JM7ZY+4QfU7lnKANGFeIZHq/L
	 D+0CI7pVhIB2tXy4D72T2mYXmKWxs56TAJaRoG7HpDqNKlrQHWtIqfaLT43V/RbmP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
	b=VpI+eTmhr7a0fqihKDtW8triPMw+ZSKMvSMRR7xjYo54/T7kzbWQZIaVSVmuKQP6aYWH
	 KsP4sgsSPBZhh9zV+9xicEUT/YCElRlbGOwXBi2aocY2YI/0l/CZyUd2LyLaZ2cfP98pY
	 WDeAmqZ2p5xItV11HG1pxdzXEesW8FNbTddqaI85MnZ/x6cdCBiyDxSbC6QNVuoBYX2J0
	 gqI5r21b9sMNU4qZ/BVySRQ9iXTYOLDFuXlwcMKhqBbIg2Dz15xCMIR9NL2Vm7i5aBQfz
	 L0FTnSjTaQJ+nhPt5Wt+R9uG8nW5m0oxi0JphBfaY2NUy6D3V/RN2SGT9vXp0ZkwWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZI5piNY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4F2606A327
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZI5piNY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so10788452eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795909083; x=1796513883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
        b=RZI5piNYYuuQu3cE6Mny7f9x0LotIkcYrab/r1VMfpAPKFZ4I4ikQinxa16p3BuCUV
         L6lmf0q+MYl2bsQLBhkKxrGT/2zPX6/bh9hcfxTxXLd5+yNSg0Y/hvfjrTZwSOWFBwMi
         iyci8ZU8IP8sjQ3HyW2TIJF536yzSl0dbyGT4gTNytq2ycNO8lqMLtHRGHnLW8OKTk/L
         G/Sidxoo4UOmtjb+1F3wrh6wcq07ev7+qGaffc6io+Ov96KmD67673Uu3LAK2JtjoQ2G
         pcwbSiRiWEk1TF4xhhk4d6QL26GxeRB3AV5+2UvxMEIOWRoSABqTQatIYCscHapRuKj/
         IYcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909083; x=1796513883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOW9K62RPRQbx+GiHqAMC1DD7erJnc+ksjsTibH5Vmk=;
        b=eGahhzR19fw22CAKbtXoAb+dhNOYA2FwCiWI04Z9Nk1xCTEzAjlEWTgcJi0sTzesKQ
         UkyM5j6Q9rd59H50MRDKUh+Dz4fOYSw9r1cX0k3NzzVDrnVIW9dhruDEmu5rIODnhVmx
         P21by5ZFmmpbR/f1/XZwR4VVCzYjKWHESxPAqni811z2/CyBbyc7vRYvSnej1VgKJi6F
         F9uB6qI6/bgGS61OncFNxUDgHzSftIWR4IdOxQCf/RCiAIclj9VQQ5bK4SF5ouXJdFQs
         RCXzbRN8MWOX+Twzwyi91aII77wr2XpF2XWYcPOB1jsA2EUxIZSE17qu9zoysfmqw7jU
         6bWg==
X-Forwarded-Encrypted: i=1; AL+hErFos9m0MqKym10tAismupQ2+wmvKPARPzg5g3spRFdCnA4x4SccfSIIleag6l9Wy5VLtSalOK4vErjFZ4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uWDisSTdF9+6gQLvlsZf853PPtncas7+MRayNmv1dnJIdTfjN
	HcjnoDu0xmCYlsdggi7s11oe17htvlNqnhpvbTi29/JhVAmgprJTCi4j
X-Gm-Gg: AZFdTZfxssGCN3TghnTygycUfQ8oZS9a1mbFRM6pLDuGkJYyDYdNgJFX7mi+rXk5xa7
	S98QtzW3UgA6514sheWZk7EbS8lqRh8/9n/8u+iPfh2JeGdSWiU9mGcQvl7sfJIG+BvIvT6I+aE
	HMR0tRqUMJ3RtSXSG9OP2NwZc3GQaBtpuKmEZmc6n6G/mIfWZizc/Y2RZM67hEuZ7T+fVh5Qptg
	Hz3Mobv9xOY0uFSD/vo2mcsz45HiQpbUTZPw/3R3pyYPNOymOdVOrpZ+/FjubWt8QFG5TrWWY/P
	kkJ6MlLObMfFuqNlp+WW4z4Errqjt/9+HeRYT+TSZXUqqwl+SiHzbS5t6+Okfwhj8cYIO3Mvk8/
	WNdEc7BjIuJBOw5z7WjyePfZvpdrtS5mjzAA6oQOr98Mc/SKtCQlGFUyQAuHrXG0Tcqdm63BE+9
	67yOeuCSMrJVmB8SgmG6Gn/PrcVGpNj4mbJ5kjpe/g7XJXuJ1gMOeptoS/Dv6ixGclLkYQHu+Bc
	cbUeHW0X/U84CQBRhSLEXzL+YrsmiCXabsR1959ARZZ9x3LuOaUocmfWW4axGi+CbtoKyD1tj2Y
	RKfIoKh+2MUJ+vFmuGV7fXBOezbabTVUcyJ30zB6t9KD8HMoXci5tLITbMlzQDpWCkytmTBFaM3
	13k3PxY7CMNby7sievwcYhAZIlsKTyQ==
X-Received: by 2002:a05:7300:c8cc:b0:386:6116:c389 with SMTP id 5a478bee46e88-3866116c625mr23775281eec.15.1795909082707;
        Sat, 28 Nov 2026 15:38:02 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm148581220eec.3.2026.11.28.15.37.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 15:38:02 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] tmpfs: escape the space in the mpol mount option
Date: Sat, 28 Nov 2026 15:37:47 -0800
Message-Id: <20261128233747.60722-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

The policy names "weighted interleave" and "prefer (many)" contain a
space, and shmem_show_mpol() prints the name as it is.  Readers of
/proc/mounts take the space as the end of the options field, so
mount(8) reads back mpol=prefer and an unrelated remount replaces the
policy:

  # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
  # mount -o remount,size=128M /mnt
  # grep /mnt /proc/mounts
  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0

With "weighted interleave" the same remount fails with EINVAL.

Escape the value like the other fields of the line, so that the space
is printed as \040.

Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in a 2-node NUMA QEMU guest with util-linux 2.33.1: findmnt and getmntent() show the whole policy, both remounts keep it, and the options read from /proc/mounts mount again to an identical line.
Found and written with the help of an AI coding assistant.

 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..75f0223084a7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2045,7 +2045,8 @@ static void shmem_show_mpol(struct seq_file *seq, struct mempolicy *mpol)
 
 	mpol_to_str(buffer, sizeof(buffer), mpol);
 
-	seq_printf(seq, ",mpol=%s", buffer);
+	seq_puts(seq, ",mpol=");
+	seq_escape(seq, buffer, " \t\n\\");
 }
 
 static struct mempolicy *shmem_get_sbmpol(struct shmem_sb_info *sbinfo)

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.39.3 (Apple Git-146)

