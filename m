Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115521;
	b=wBqCkZQhknHauJNlve9CBv7EtM5YsPBdOBUvn6fa/oCttf9XbKpnrHYGY/GSM1OJpxTM
	 U+3YVbhkdffsyDIEP/rGRksXFy6obSv+L1LFuZzwprRJQHL9h3geUbqREKDK/UHOS2rRV
	 Kz5WBbwS8TAKqjQa8D8K87CAj7RrYh2oVpS304LKXvYNXGzdZy4ocUad0B0oqCe771bct
	 c8Xl+9WsRrkXdUjGscND44q/NQ+fWo1UdtlXF+yM3x3kdRh3RGMw7AEgA9D3kgMENxri/
	 8gZ0huUd7q7PPOH25BPFFm8LgC3BLponPK4DKUPyDt8L6DpSp4kEuTqom/vJ0PIRojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
	b=z8xdtBvTH5qFclAkJnh/t2CGtlXu3aaiEwEI1klron+pHpIO5bkmxpBCL889xXkC4nmW
	 3LQU55/+wObS9SkB08mYFhcYTeaymYO/u+30DGLgYFNG+iconXN1EsVPfDiAmS82wC7fE
	 0bdXRub+xTpHidWeTPZurI5dBBkn8/Ff8JKSSFYajK3aYswZU3fZuHDaFTZgjnPie8zuf
	 YZN0U1sbUFgLtRh/WD0SqaecXfFTFy5GXMM6jZHeKv+ReYvHwtMfIARDG0oeNG/x7yeJq
	 odjHgqWCTNg2YGSu/CDNb1//o1MD7Xg/B5TELp1oqhim4gLfQ8XZMcrnZsCHMHp0TLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCEdRfjK;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A938A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A938A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCEdRfjK
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1348604b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115520; x=1798720320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
        b=kCEdRfjKMf2WMslO78+PcyIWBdFZv2Zvs51ukLBL2VJ88Cqme0Rx9A+58gdQ8gzqAO
         roONss+VopDPKJgWPOKub1XCUFSx2+A6ISQPqiH/GDKC7/t+l4bPyW/WPLwbdSF8dLZJ
         Ngqsmbl2LqbMTcYYOGXOBE4lGS9w46YgL81815fGxOyDbgogid2V0OH+e5icdYMQcO2k
         Mz33j54PR1vwRC6cjsNK6MOeyozvKgpU2oTHINN+eSvuSARQlJcX8ta5G7IgkoYHfkFN
         ccVAt3X6HFOd1HeObfUyxd+q6U7VXvMKrTP3Lt0LdGV04sHglk4cXIjYO55RLTT+CP6r
         /ROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115520; x=1798720320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
        b=2nvFxJjopxWD5+R7pNOnhkazUFPeoS3MPeNfePhgU9botdjbG4a3Q1SrTeeqBAPvnF
         WLKSpLxY/NddGt9RQ2/dJ/BwnVYhBh8bfKMt1hKXhTnMNtsgWJ5WFTIazyHcAKCtqNbJ
         ScZJCy5RBXCTqSKZBC3OUKXFdQ1Qu//+vJAI8pFia+LVkjD4In5DUKzg9aK8KZFr8wz3
         QNa01QLlAgK8WGegMXK2y43uC74AFC0F5pJLkltof6enCS6qWQUtVD9tW3C35x61gila
         cAsMJ2VI8eTzkp6bh1LQR+soRDI/2Gwn/DzPaLkZGe/G/fH9xjkGngYvM32TvqWEq7fE
         K1zg==
X-Forwarded-Encrypted: i=1; AL+hErH1ApZ/furuyrIDkKxNX7mjJnuuBmg4dCn1TaCQuJyMTJkkqVdSnIHM1kearckyaPiSODnNNhN4tKEASys=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQbt6jXLVMeHVD/LbXr0Gw2rLEltphY1+OXU4kZS6KQynWM8eP
	yFmE2PVnwRHOAKpnM6ZsEi4XshDBb/MAM1iXQVRLISDM76Jo15uh73/9
X-Gm-Gg: AZFdTZccMY4CwhSYH047eKw0HP+K4pLF3yFkbyQdzzjKxwhk8SP+InPel0FAWQ2NFT3
	RW2/4uzshA53Aj42OytwRBXn03N+WCgAnzJb+ltznIOW3EW6iFPGY4LgnpcU4rcjDTAtMxEHLPK
	dk6oCnwmAfuuUyClMHdKY/eWDuDJfCGRRZlKxQuGCPXtmmWcyCXPztyj4AaHLfD7oVrJ+CZMHzo
	S966jGDfhKutUMIfK6Hfwq3dhC5pmimeFoDKnWKxa0VRLfdbHPjQEFPGqxE8x1B+ZwwRJ+URfKC
	dYCXlK4TOhnRz3o0FRqr4dEJkKmYnROxE/tmcJgZE4L/Tvt6Sqo1e6ODdXiedFoqVs55j2hyzrv
	pAqehcsU823Yz2Og3YJmZM8i+4soYWdTkJ1zZ8phVCaNV1ktbmV1V910vulm/yrIMOarjWm8qSi
	VPCrwJtU5Cg9VTDVE0pyGYALidiztU0VQpCKRRTDIf7waIKx7bQ5lbtrtu0y4MsrmwMu21jp+CY
	wP4xAtG27Aowyxbc25lIMByEvW6aPR96aslfTCmGONSt1NfTt+91YC7YldvRo2tMgKrxS20LeSj
	+xgRl0SrFSDUe0/svzVM10IuJ4mfocGCh28nip0V1fQB4g==
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr7277779a91.53.1798115519889;
        Thu, 24 Dec 2026 04:31:59 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm13303885b3a.44.2026.12.24.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:31:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: struct_ops: return -EINVAL for a non-zero module member
Date: Thu, 24 Dec 2026 19:31:52 +0700
Message-Id: <20261224123152.1241512-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

__bpf_struct_ops_map_update_elem() requires the "struct module *" member
of the user-supplied value to be zero and fills it with BPF_MODULE_OWNER
itself. When that member is non-zero, it jumps to reset_unlock without
setting err. At that point err still holds 0 from check_zero_holes() or
a positive value from an earlier st_ops->init_member() call, so the
function resets the map back to BPF_STRUCT_OPS_STATE_INIT but returns a
non-negative value to the caller.

Set err to -EINVAL before jumping to reset_unlock, matching the other
validation checks in the loop.

Fixes: 85d33df357b6 ("bpf: Introduce BPF_MAP_TYPE_STRUCT_OPS")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/bpf/bpf_struct_ops.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index fa97cadb1d0a..f7db6826047b 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -1011,8 +1011,10 @@ static long __bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 		mname = btf_name_by_offset(st_map->btf, member->name_off);
 		ptype = btf_type_resolve_ptr(st_map->btf, member->type, NULL);
 		if (ptype == module_type) {
-			if (*(void **)(udata + moff))
+			if (*(void **)(udata + moff)) {
+				err = -EINVAL;
 				goto reset_unlock;
+			}
 			*(void **)(kdata + moff) = BPF_MODULE_OWNER;
 			continue;
 		}
-- 
2.25.1

