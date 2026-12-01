Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094782;
	b=4pK6wiboLwP5FVfP+MrqgilIYH6CEwLi8l+wSErZaETECCe6fZkKx0WzKh4S4nEvjTlS
	 HTpgCHum8oZhYnqZaICt7sRkToAkIqnYloPtepPfVz4LULmudZhvggBEyisMQ5eqa8JGe
	 mwmRQSq+o4ezQeP/sLdrditgW+tcyqzTRJSwp2P4oi6EUETVx9k1GxrHqc09LWG4WVRhC
	 Y5yov5RaWL9YqTf51S2cdE/0uT0ipB9rVNnmGnLkFqgrxVfvaNc0iEmadFYrKpGz1JM1J
	 GluLVrDkF2Hwt9P+gZKm6VnNe3qibCcVWVSqUxc+uGDjAZRMakl8dcQZ8epI18Q+T4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
	b=LcWNdY6Xvl3T8sFGGgyJQgbXLfbgGEydQpfQ3fJatWha4CvJs0BB70/Dejnh7wyoFuM9
	 ho8V44XYWePuB5MB0byN7v9ZYAr8Vd3m9qg8zF4mIv58JTUsuTDk/SK1CZBSc65Ze1FaU
	 fvOsr+A+yDm0x3XrNNAlNkfCI6FbtysG6tU0b4hn5MFxiksSMsr7xsggdCX4D4I5Fj3cs
	 eBu8lUCBEApq0hKvsGw6spQihLv5wPC5T27ZX/8pfOCn3ksqDm9wLuHOrg+bmBfWPsHHG
	 SuXamKYf0ZH3mOihzUMg61Tp8/ymdgRDLO73UlDujB8bW4YWPXmpvn2NORhDutjP/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D308F606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D308F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5587404b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094781; x=1796699581; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=vAjZl9VjdSfSDxjeW8zgHtnkZcTiM6jrIGxMui6W/NR58ErYb1SvCTY8XvL5R1zfWD
         ZjO3tQXfvLPXqMKn0tsrly63CVOyWMcHYBrlRWqo3LsOMWQTFw9yGkegQnL2k4ZLR6zy
         fAY1LYcrzvFp/tzUMTxwyDv61tJgPoiMGV1v/gKoH7rUIehD8GP9UUj7wKIwVKSXKYGQ
         tu4+QNQ6h97cciVi8LW3zpY5QmR0H7sDORC2DnBJspf9elM9xXh7UrAtuKa87PYvS5q4
         raTjnExj0fJ76KjSa/DU3PX528vhLMTOHoKRNkgPt5Y7+igRrLsam9nTzgDcL6RYKehE
         ToEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094781; x=1796699581;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=CaivcpRvDl2rXFjLhkGtWRaNNjD2QE49I4y16TrqO8vQTJ5oFDenNQt456B8BJp/RF
         eQSU+dJU0Imo002jO5DxXR8qNRJD2JdGLmNYvvdOjLBYzisOGw/soS9KOYlcIn8dVk34
         ySCLCRgXrkl5e+QZPE72FcQcsVP/EkD4ZA37AxAVJOSBI8WmgvsdU1vog3126fJSZ3xr
         DE8lqJ32jFxU0dZCwc4dzBeef235uFuQ4CAROl0eNbFOc8WLzXc3k6wXjPNjx7euvkJ9
         csDoRZZ7fZ6K0EtbbUg69g+5tiVqml4378FDyXH5FS3xMrumbpwd5LJD4yLSLnqm0mXL
         R/8w==
X-Forwarded-Encrypted: i=1; AL+hErGC9FvzOdngmXCDmziVU+Bdgcdh5zqMG8lEykVSHvBJYNdgWAmyd2lQnBA+XbpYyp1fI6a6eWXPchsHeNo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k9+fWecVEryGPbdWTWhZcbf5IVOAsSxxiig+miJpXH/Jw08zG
	zaJWkYvls+w4yQ9eMsZiuMPr2jsJ4qmndEv2taOsHWrOmBv4WBbtFlQ9
X-Gm-Gg: AZFdTZdatlVIMXa7i6mMXz4LDM//TcwkKEL2xc3oBDXJodFTbLXeUAaKyKsVwdhfhYH
	wCuXc52ZDwJmT43/N4XsBFqrb7IwP9CEcUnG3MeiV89lIpR2pmR1wBrrux0nXf2YKxXyt+Uiyt5
	F0VVsAYd1+IDKmAgKeHtfoNzCWPeSCV+mJ8+zEv9vYMwnUEQhhfV3giAwvplu7WqAQxzXmEhZz8
	r1/ynNaWRF9hBtEMZ+rOIKHGbpcG5KyML12Ib90CKWgfGZ9lpIabM6lqRzEtGZT4CDOI3Gl4Xw0
	IhnEcKmIl6GocVQBWLcYnMg4OG6qt8IuxU+iJZJKG1FW8Tx7zG6eDb1KuKmt5etHECBS49YHA8H
	AFbm0zJ3Qk0y1Fk/J7WHa6P9dMPmz7VgaP3Tk84xXskF+AFN/JQAKS7b3B1B4N7li2r2h0FrtcN
	Z6jq/qLRBYCIZ15auPGx+xWvKl6jViwTM67BwRCl9mU+s5BnGVsidsZPn+JQvbH/9lJUXncAMDB
	K0nXzLrU739cbJel1lHaHQ8BscBMzQH0Iur6Z3FpNQIpW0OXN5s2imkfQN9fjVOIhywW+aGqzG6
	qMlwhxIMmiArkX/BIfYClWXPeXC+3tJKL2TY6PtH0AxLSiUwZxBJ8x2O0KyX/0j1EEOWWi31ERr
	7tkYDcjPnCAcaR+40h2Rwjmu80xJIsyI+AgfL9RUEk09fS8iBe9lsHPmS
X-Received: by 2002:a05:6a20:c915:b0:3cd:7ba2:e669 with SMTP id adf61e73a8af0-4014a276b5bmr37000075637.10.1796094781014;
        Mon, 30 Nov 2026 19:13:01 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm13384929a12.26.2026.11.30.19.13.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:13:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:13:00 +0000
Message-Id: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
In-Reply-To: <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
References: <DN850V177P5S.2F41971NJXQTD@gmail.com> <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 12:13 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> It is also not limited to v5 and v6 silicon.  __LINUX_ARM_ARCH__ is 6 on
> any kernel built for v6 and v7 together, which imx_v6_v7_defconfig and
> omap2plus_defconfig both do, so current i.MX6 hardware takes this path
> as well.

hmm.
No arm defconfig sets BPF_JIT, and nothing selects it on arm.
i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.
multi_v7_defconfig supports i.MX6 too. It gets 7, which means MOVW/MOVT.

> Neither this patch nor the follow-up series started in qemu - both came
> out of product kernels running on real hardware.  What I verified under
> qemu is the version rewritten for bpf-next, because that is where I can
> run the whole test_bpf suite across several configurations and compare
> the emitted code.

bpf-next doesn't have test_bpf since October. See
commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").
I doubt your claims.

