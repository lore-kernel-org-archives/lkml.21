Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208229;
	b=pZUPdpQXkk/cm2gthJ/9msMY3N+pglk6VPecbbWKLnZCsRiuVM4lCe5yphucvsBgDfav
	 Mwqn/Zph+iQHNId3Z3Q1hkKyj0CkQSErww7NsUvvVmps9STPwo+jG615gEvTfXRW+T7mA
	 kbCEkIChZKKrUGPHirIgjRN34Bls6yUdXx3c7XnbF4h/lKLAY29aZMSW8U0Xd8qD6C0Pu
	 UihLPCPpKH8Az7oc4FKgwdf7aVLsWCjIBGSThgahEXBAxdrmI7c9fEgbQQeFnFkdeEwhx
	 LMVzSNDMm7GUQ88Es0Paq6loKCEHF2UWoecvtQVQ8p2NlrtlfYXxmSETKlAPLB0NjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
	b=u8niifF3E9T1L3AlV+ePKH2FsZkHyjyzosBp4c2aB41If5xJb5bZCJGaxEtnXBtNxAxK
	 M7ubLTjhUuZghtF/oQFYlj1nnATrKvTBp/Mw+aH7uRJwSHZq42iUSAJo8GpdJhItQJ6Yd
	 PhBNrQXElSM+eLuHkwlX3hB9rdEB/eTFh2m+4kT/o+HpXmNsBGZNz8wc/mapB7Uthx2xQ
	 uBnj8qznvkvadw624rCnKBZFdyGO4Kv7D6Mtk5xSpLZow4rx4VSil95CG09aDBJw/3WLa
	 1KlSOqmVDQcU5lcp45HehTVVfh4oX7ZGwSK/h77iU/7Ua1WIteL4gRGN4DaRvatgpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9FW/0LG";
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C017606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9FW/0LG
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b345449fcbso690256c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208227; x=1798813027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=n9FW/0LGRWuNs34Z89iiXzCiLHQezUwg3kz60QSW2ggeUzxqLUWQAB+1QhNvJHa3vL
         zoowmWUPGANBDVIYeOmXGjavGF7ejM0Jq8MRJ6c160fJ54tyU4ZlodVr4JoL/v+6dsyw
         hIZvEXqvS21CXdPxeYHCs+5DLBEIM4oWntjIfoS+Oboo7phuQdGNH520G1UwgLbQP0qu
         Xs/wnmX5Bml0FY4hw819AA76fegP+RVN3LNdoJCwziRfY+FUlPuD6FGW5xTsKUeEK2PZ
         lKwmwpWFIMSYMrBB5N7cBxilNcn3zfWUPpQ4SuK4zZovW2xkOuCXCdrVCOpcaMKHxoF2
         gHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208227; x=1798813027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=AOTTgc7PSwNiMtX0o+Odf834X6jd2EpsDjOuZB16kihoaVt4ejlT5oGmZO3ekySGmh
         VURyMk5qhbZFfaHzGnItsAqNeL4s3UrMg8mrk/9POpydgzCR+vszpZWkaPv3YmModk9A
         VCBg4O6RMKjbqUuij7E1txWOEE7+QTpnVxT1XD71Xa2c2M4NM0YQL1u37mK0Vxg2HRp+
         3Gf5k4MZMH6EzkXNpByeKQuVc49Cyt6/2n5JyPi6FDa1d2eyJ9vdkQAAJCgER+EIAxVk
         uPi/MlzvSqSmUt7SnlQkyXrl59umH6OL+NHwfm6SDzcua+rQms2B72DKFNtQyl99eTSh
         NLmw==
X-Forwarded-Encrypted: i=1; AL+hErGJBOiGZh9iKYFTl4QD9s4prNznxFfFnGSWn0AClMDragkRH5QkQU9BcUXKvAp0Va05zQ97E7SOj0ej4uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGham3pEoN+97zC1OwuHVYL8UEy6grw1EM+vjGqy6lbioqNmcIZ
	vpYm0XPmGeREv9n0mWc4LoK/kblMufUYeH4HMn73ZxxkqdREbK0cKhBU
X-Gm-Gg: AZFdTZfG+rZUzQ0BEGkjR9ywtbFyJ4RLoBlukagiCDsU5GURWHrRQ/Oy7gwW72/xK6v
	6h3kUP+YlxnX47q8u2URHqGQbOO9qPQhfaNAnslH4+xpT2XQyrdRAIhe1EV0lDM9R3MsXTspSl/
	q6mAE4daKEVcFgMrMcMmPnzYUH76pgF/dLyoImKoyZNyioHmcEbZUE++pF0jjAcKKad2Xvc+Jup
	5QJ9Kov4AG/C2mW2VGVdo+LKI0XGLy8+z8XbjLSxjZXa/GcfWjj1ItV5O8TpgtvscFNjsPQPrhN
	D9i3vshK2g5MEdoxy7J0Khe1sB5W6zESaGtWO4v5FWxvhdB/Qpv7Vt2lOaEOSAE5HFIkQyQ0Bv3
	59lCbdftnOB9nuwn1JicWmtWcM7Z95CxYOvmOyidda8nIu99WF73g9ClCkt4b6i0/obYEFqk2uJ
	ugn6OyQ/9TzQcDQ/HgvquhAr8NhrolslC2PPR9sEpjCZYLYovUs0mxKBQ2aOKUjZEnzYVM7eLSZ
	XzYaS1uHuMC1fjMBFX3/Ga2Yxpuqu/6TVf6i1+IomvUw38cWR4uLR/UUkX6Kinf0rANZiF8N/QJ
	7HRusbIJNrhUYWuqq0UeKJXQ9crz6Qsr9duxOSm2gfa7bRJ2CszSWzUGIwitZ0UrpMC10j/WmZ1
	cHyTwVXW/bo/1SMKb
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr16050280eec.14.1798208227261;
        Fri, 25 Dec 2026 06:17:07 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.82.61])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm25461624eec.23.2026.12.25.06.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:17:06 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: krzk@kernel.org
Cc: abelvesa@kernel.org,
	andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	sinofsovereignty@gmail.com
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Fri, 25 Dec 2026 14:15:28 +0000
Message-ID: <20261225141528.3199-1-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179818791250.33409.8045880435910108462.b4-reply@b4>
References: <179818791250.33409.8045880435910108462.b4-reply@b4>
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

On 2026-12-25 09:38 +0100, Krzysztof Kozlowski wrote:
> This is never part of the commit msg. Please read the docs again
> instead of relying on LLM telling you that.

I'm sorry, I should've cross checked manually. I'll clean up both commit messages and fix the sashiko-bot
findings in v2 after re-testing on hardware, manually myself this time. 

Thanks for correcting me.

Regards,
Bhushan
