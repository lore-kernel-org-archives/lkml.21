Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071051;
	b=D9U8XZIxtXuaKDc2cC4eaNsryJexoHYhud1lThBd3tx5NhLVvwqilalZlwULpuqJ6cQE
	 LHg+n2lmpxk+QywWR2s+nsu3GY2togmae9zM4lmUKuI14SQjrE6+dXS/FSpc1CrxBl9zK
	 bIcu0Mcut2N5Z00JDsWtCyne6tf+d73KFAbuuU/LjZyDH7pADLRRRBfMktWIPUakHPhdw
	 QglWuH1f59b8xfC9r4uMvghsi11N35ImVR9VKQp+Aj93PTP6zjv3SFQvx6xLv5fm/pOAD
	 Z2ruD7Du+4aLBPAvU9evuSigaeSdABVErtRHt+JlumgkuU20Tt8cbYPQcwiHEeH+lIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
	b=vNYHUJ0OgOeje1A2DEPHqfSAgc6ld84KAkDJF2GBuQg88XNkzwUtIkjAMSlnBRHF0m9M
	 +9SWqOvBri9gpH2eUWHV9ppeXdtLumR67b7p7oH07TLzjng0Ol4kpxhI7bsg8gK6QZYPq
	 uDPcJ3WwGwu4XmNwP6z4nkzc2TvbiAEJA3vDEE9dR8/EJVLtErB9HMjHwrw2Fugvsv7xQ
	 g2rY99j8xn/DEh4LNBVO2k6LTxWlW2VaBGNEJ/MPt4Lf5E3hkfSAe5dBJdHIfacwUYreF
	 Fadvkk6zvJ4H2kTDo7Ys2E8/jzBAaNJkOChk466TcCAFwqqbVil1j4ISGxyigENx84A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550C0606A682
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550C0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67da564d9f2so2330279d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071050; cv=none;
        d=google.com; s=arc-20260327;
        b=GKi6fnZVDokUHi438Cxmn4FKQcBxjCLVA24pESx1oaiN7oUmlxVMQxsEvtDHOMDUNa
         pifW4cUh7gBp3I6ua5ntUEC1aWCquXu6nA6gkTKDgoiQFLc/F24YaSJZmbsdB/5FLsfE
         VmiAgeZIJCVJSIHpGDiC/sBZMsvUFQA9Q4lPjzd1FKx6jwyCWV3N4nHNvKDrFukdRrsD
         IIGsBBMvbmycJLCRn7ZKGxS6XF2i6+iMZCbtEaI7IjPA5LVHsD4SNORcO0winD2KzlCE
         H6nxH5vyvrJW/AKv0purNyZCDAOoGHSTxnDWAqMGatzELFxuVC0aq48/9hoXuItArmKZ
         +tkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        fh=HmRw76EPBYkk3Hk85qWoWWF8NgKYBtxGhv90R7U6Up0=;
        b=h1K1k95o+oABtSlUYpR/5BtbIW+MPx3Z0ZDqTp7OZGt8AvXg6a6HXKC0SjPbk/hiqn
         Rk9z4fe/zHrMvXg5khT9JgN9pXSh94toZt/2napQ8uh1o3mZNa0t0V4mm8Cs9k6Zixhz
         9yOtZ/JkFodQFAtgvCy9AmREblQetUt5n65kfSPAbnI4KWlVGojrsnCEIKegLCjYtUfS
         KeQS/T5ue3xS0MaeeU0J2G/v9BK9PtvnH9Qd2RHeU+jPvJY0iaBZ91Nq0Hz9Tq6oqY5x
         nWM73tDZEQ+ydeIUgQPEpPEgDLJo9iLi+FJ2PHP9NTU+NtQtTxtHI6AbzwbJssrGtyKi
         m7gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w4M574loplsjYI0WlCl2GaxgNjWeA9CS7Wl7GJUz1Mig38ZP0MsdqRLvKXxMfKpgwa
         D5wZcugSgqvLAV0y2MehU+3cGahGGUjvx7/D+hcUJRqZ5sXd0GdXLaCXEs0AN/3STFt3
         kUuxrIQXZcd05Wfuk+puvj7/zQzEMYRROffbaRBalyA3y5t495Tn/WNw08HLk4HvarNn
         Mxc9ozQZZDSi8Se4aWo1qklR39Z+FVD6IZmOv7AmL8HkJoweWtEffrKiMGb6dd0fC3tt
         IWG4F/SUR3OytK2vqMpvBNgcvNdqvxXbNnIpwluMQNgZgt7tvoGKTjNrNxGDaWLOrxyt
         Fahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=iLAcvwlS8HFIFIrmX4Sc4y7de9hQwZwDQImUtjP33LMBcSXFL+MfJaE18S/Q/P+qGO
         nWJ+3oGYRq9rsgJjjE00Wtxl93dUrcLNs9D0YTIlE9XAcftVVLaD/jgCocshv1I4PPZD
         9deZbdTIRqm8kHJeOyowF1F7vz+zuBXMgNwZbxM8A6FT/WePdUstpLdi7RRRCxWq6ONX
         IggnzbMBK/aRbqkVBX41vUcnzpoOz1nhJIffG9YI77K+cz65/lWQGi7TaS+7Fghk0VP7
         zVHQ0TNit656E1hE9UlXIuLTBeITG1cPjRVT9QB60yUk2MXp4jC01T9O8C9xcv+mETkc
         VT2Q==
X-Forwarded-Encrypted: i=1; AL+hErEWLgA00N2AE2uVScM0n4C1HZSIFcxoXIP1vanF+4+lW9hXjhVfeMW1nwUUaOjAYePikUP5OQMZcYzKd7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMh6RcG35xQtNGcHakY4kM613oDL9479UcCwVUVkcQYcjQCqoV
	OChGFZ6CLBITDLGjYrgqcqnYDjRE4YJ6U4Xe9q49blSPVdLmRjtMWY9p5EHp5aB17AbR8jXeS1W
	E+TFMKeFN2y3p1iG3PsOxmCjMHPx7rdVf/sZQlCgtKkI=
X-Gm-Gg: AZFdTZdNzJxp2NHRRK4ArargTrjIIf+UUFB0dFANj8B4dvQMzaELlOPc41HieH3tAe1
	/shpPIV7GaPTSKghpO+CXHpTqG7fTPkbc65AnvGGk/y9/DPDd7iFGPdssZbrrxZJ4XfuqtFDtcZ
	6K150tp06nD/gBHaSIfqLJKFosT35xW+l9jV5rJK90GL5Us5kV1nOFGjDNCAL1uZHnq05KFj7sg
	ScmjRmiiF/uWyER6h94dAUIur3TtN9R2ra2aJwchjItdM2gDYt8nTqogMpPndjwGmGdbIBLJPJ2
	x19wnD8fkvJoioKEQQexl1R4PPaw+BRQTndb70ydxKWjfEOz6ZLu6uFxjvgHepkHSSL3Qh9XoN5
	D5Ws5lwngwMdDmHAAXZ5BqpLsZ6VCzk0QWItFFdH5mhtMPrMT4/9OBKWpXgZYwFnZLChtuZyqxK
	F7E+SJXe1lpNc1jt+6PWE22n5AyatdR+lwEb3e7Z8s2BczQU3la0qSEttCxXs=
X-Received: by 2002:a05:690e:11cc:b0:679:985a:3fc3 with SMTP id
 956f58d0204a3-68067e6698fmr135378d50.85.1797071050321; Sat, 12 Dec 2026
 02:24:10 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:24:08 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:24:08 -0500
X-Gm-Features: Aa3M54riBkB-htOYoRMEkKuAPb_5Sb-L60D-GWEDofZkNOcH5vqAoIqQfARPgz0
Message-ID: <CADaX-_ZkQv=dyiaAbGpJa5q_bt1tTRCJNqxqAyHcvPPapEz3fA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

(Resending as plain text; my first copy was HTML and the lists dropped it.)

Thanks for reproducing it independently and for the detailed write-up;
your UML numbers match what I saw under KASAN.

On credit: your v2 found the wrong digest handling for data-taking
algorithms, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is right, as I said on the list. The final call is David's.

Yes please on validation. Once David posts the messageDigest-based fix,
let's both run our reproducers against it and reply on the thread with
the results. If David wants your reproducer, sending it to him
privately makes sense; mine is available the same way.

Gy=C3=B6rgy
