Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644807;
	b=4pzJNNzaVF0osS5+lPCBLrciJcCRIXgbQTwYldYkWgkJ1d6AzZk/uDLZY1i39qh7zTE+
	 ZX517lbK2vX9HwouWLtAZ+rfDrZKwP4arutUGzBzkQybUFQqX4GqXWtbzIvxwnqjZqNyF
	 b48creIsJFF+Lck0htKWLQ2U+qco80+ZMoDelxy42S+5t5BTA8lmLnyUGtUEBdG/ExYs3
	 p3lv0ggj2j4h8Y2+4GVoCWoJDkk8r8vxUtO520ZFlv8e1MWzGY6fbHSyf5cO0TT//UFMA
	 XB+Ex8nZDuw7kO4j/+jDDxvbQpazhNZzcBfkLVqPcKQynvqyhtHJkvD9f577YCCxSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
	b=koSvGyqINMjRZQerXEXal7Wr//9hZNNM+0AZ8004vnhDEYgxIR/2p73RiQnr8qSVSExi
	 odBzfzRxGiphmyay519ywXPjUFnZlFVtbRi6Cxd25FVV0+i1TzrIqawajwpyZBRqb1RB/
	 KU6g/Yr0QtgUNBfQnFuX0RsMmUhxHiGzNTeHjBalf+y8zjp/zzxxBiatFa0JniuZjVbub
	 Gtfl+x9pnVMSxk0JxZw1okXIgjq416D8eyXK2lQ8e5MWxsqUrDh4l41YBAXUKSo1BeMyY
	 PyIev3SZ6yfjk8Bl0gBq0wSyKe4ER9730/qyOaTMlT1ml7pWRcrat67kzYY9Kh5SCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMOgXT7Z;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B15606D9A6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B15606D9A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMOgXT7Z
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e1934so3470133eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644806; x=1797249606; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
        b=YMOgXT7Zq8L34UOYJnMwNu/AY4YMUUhOn+PdiMXjnAjib2hS9CCTAOeSulE815uPbB
         omn0VFSv71bm9bIUwDt19O3Pyzh1DpqZC9CY8q1X5MI+/15A+kpQTBWGIJt8HazXNp4f
         HemkkBs7XRW4S4QWL3w18zPqaDcHK/52xZ+zH96Xz6QthlnNww4TYXThBZDpP0w4ypSE
         orT7oQwAu1RRuO/0ld4onnC3mD3T8EozZ9D1UHdJjdhvWkFb8NxgOGtlnmemfdgwSXUn
         qJElkx6dOZG+t4WMSLFYlQQEDHZGFLHM7Cnf92oI5CsIy4QYdVcy1t+C1NHiwCaby8LL
         LeZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644806; x=1797249606;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
        b=qDNisfA+prKUdyoJTLc7seb+hA7Yyl+TDLPWCQykf4xtu1bz2XyD9ebtwejHrWF+z7
         JWgxq83Lx6wQMqYrLNMFGHy1AFlZy8IJ/nPvkLuCXpVxADoN6n4TJ+429HDUvLiMJm6F
         jZEWcJN3/RncbOSNouAXLJC3w2FExWaTHzffOal4+7IBSSvJU1BVECskO0nK9PQVn5sb
         gCKNiG5GX7RD+9uVy2WHauWiNtDqjnDbXcEwRAsBHDM3sYd29NkvTXz4DBaIvYUGwml5
         2CGkmokpVBKkAqZRSZlHJZ9ipRZEGso1OfN8fVCukKCZx39+p9CLC5IVkpVCRapRFyWa
         yYsQ==
X-Forwarded-Encrypted: i=1; AL+hErEx3WMdkJBQ3ImRoYcjqr2akIFit1texnieNDMgDd8p/yiAfGiT77dP6mt8CToc4dTuMf1v9sTwKSX2l0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbcarBgT5Y8ifsP/2lkumXWMdb/SiBP4T5VHoLNAENteAExIn6
	TNEjfmoTSIBSvAWgHrmwxkXZpI46XKtjewFfyFea8yg3TTDjFRdwVIldQWQBXA6b
X-Gm-Gg: AZFdTZd2bUZP7xZ4kFwsrcHABk5UoiqA+5m4pzsik4ujgxA9ldBqmBB+pSkyOfXVn0r
	r/NDsKkipLODVg6aOM1YU5lsoJfdSn5K8sMhauKqa+ZWpAFKth/xmG98NF4VZp5o/LptACDrFhJ
	BM/yaKX5RkyIzo48HciZzXJ+qWuKK9ZWfIvDGKDVyBJ0z7xOqJomWa6mQAZw+VC2N6qV9Gynj5U
	cu8NAuPx4nXD78z/Gt+6OJnlYdz19Tt8cF3gBEddtUmBw/aoSsr5KIEYmDy/2mo9UDe9jC5qWLB
	4jtZ7CKiZBUdAZU/FdEBRIZQ182FOmFX15r8JGFMCMOYWvI0D1IRuX2sA2QtXwjFTuM34r08EER
	h6OD+Ly4MWwg76JbTI0ySrZNXAaSPwyvg/zrlkvQeEdY8EZLgAHYB0fyIBhKuu0FIM/O0OD6kRh
	ZIvnSSiEI5c2i119552yr4YKRkWAVnvSFjHbkcbNhXDc1wcv7uSOSTjHK2Wh1dEQRX6SbIpzrae
	626hLHAc82iCDnFOHJF/ybMOUYqMqcstZsqU3PLGiJJOsKBu3VdGqtjnZpe+fcKTpeFL/msK8Nw
	hHZYBEshRrhQxgzmEsy8p9EhtAg=
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr11043142eec.21.1796644805610;
        Mon, 07 Dec 2026 04:00:05 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm42444345eec.26.2026.12.07.04.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:00:04 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Manuel Ebner <manuelebnerli@mailbox.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
Date: Mon, 07 Dec 2026 17:29:05 +0530
Message-ID: <1p7twbcm.ritesh.list@gmail.com>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Manuel Ebner <manuelebnerli@mailbox.org> writes:

> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  arch/powerpc/include/asm/hvcserver.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

LGTM.
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

