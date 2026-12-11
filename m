Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988710;
	b=BGE0dTefz+6F84aPE7v0tSrHhDvFRU2BlTUvu9ksk6F2SjxvQscvQZ6m53389PJRnoTf
	 eiTtcmwOZrCSTQn+RuVZDzcpD4F2oc+Ol5Or2uH6iB/H7J//wmmP3skkJ8vJXIww7JgTZ
	 QedD1e12uxtHqW32ROPwi0AIx20ivDu4u5BCVF0RlNuGMl/meJhF6NOl6jzYi2hAcNysG
	 O1ObOtazgTeTBkb2nqKLSU9fhKhhlih68FV0lWhXFRfwM/ncqGmLid+IMGROiGbNsn+3/
	 ntrvEvP1NmSXKrG0uiLSdtdvMfe8tXe1CbUCWvlS+p8uGCWIrK+9wf/YMpLOTx2Yy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
	b=X62TFI6RzO4igqssfOLta0gtc2O6S2A0kcz1vwt1AUzgpJHBQ4hf+GBFPd4BCfh1ovut
	 GE2WshBWBGS5aojA5067IefMuPkTg/F+yG2pSEVRt0gXjwN5cOWOPsg9Wkl3EGHe3dmi4
	 H12Gb1JjXWaMJ1WX6audl89D0aBGqhrENUxLYS9kDMTpbP62QYtF8reGcxgFyJrqeU0VA
	 LleXgwCVWKIFK0pi5mkFEh88WBma1+xn3BXowy8T+kMcATXtHWlTCCAF/bq/4RY8p5R0p
	 gss4Ry5r8tBP4mutzxWGAGKbaHrhpHvqQ0+C+B7y9q/bi53+42Ncxeu9B0+f0YnX/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjOImZuw;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FBC606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjOImZuw
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so442436b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988709; x=1797593509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=GjOImZuwVHh2ZA1r7h2Kt9NEtweMg7x7a4MPqAD1N2vXHOifXBnHTpyOZeMMRoiolZ
         NBHnibkJ941Jh2eDQpv6AYmQuaQvlkMQnBd16Oupt3mF9Ae7D2TqqQnrLWteCNBYO7Dz
         AG1y3QT/TxVQ6TJCOUqf93RTZkG/zng5sBQcmF1fmlemGMUj0eCj6tkNnftUr33EbHqG
         xGkUKtZIDa9S5sOAja0HVUgknvjAl194BLTzDnT8qHKyv0fXoTV7ypexGj6+oPfExkPd
         m0LBdQNSCXZAWpkcx2jgFfYqwVwIQZND3VCtt2KqaYSlRFagsrR4ZSYG/QdaJiGXqvnF
         xf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988709; x=1797593509;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=xVisPWsvbsc+jz9aUmpD/D32YEhB0KJdEdyPiqm7ZIpohllSUizaiKczMMHk1kInu9
         cCUjA18CL8iErRDYY8/iHXlX/32XSH6gz6FzvrKK6gE2odpZd3A4dTTnmJI74pDVWuGK
         9u6glGuQnkVVvOG1klNqAP8NWaoHFY+RK9tgJY/18gksgNB8REpZ57Li5RZ/7wmYtVvE
         4Ctik64giNPtQPZSuPYXSq5YRzyNOMPdSfgPB7So6h6Az3A/S5Cp96N4i7342Na8M/Op
         6VdlV/0MPJIIJIkU9tPqHPUPFZaY1xxFS/OAjMcdIiXK5tMfkP0mOj7hQgM6vcK++rZu
         wWYQ==
X-Forwarded-Encrypted: i=1; AL+hErFhzKi/0UtWucPvb26sD7qsuP4EN6F2FCBYLnwi4wgMWNDaINioplnVZmnMYovaA1epCnLqPM89OV0QV3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBsePbkCAaiDQqvaIS/fPsxYrd5Er4li0W63ZgN6ZBVPVwwvNR
	YkcG0N9ubN6h+twwlJtA/JOz5fifRgUjDUbTJaa7jDOLqZRBAtGO1mSg
X-Gm-Gg: AZFdTZflwfy+3j0I5IjXLEdvcETOzT0bZFoVN+rw/0XDvwYFNjKk32/ygYINA9RlttT
	v6isRlyhzfeY7+GzMLl+qaNowUUa3iEsF5S4feWLUqL2WORbect5I4tDLb7Ip50TxSuFBH84ZQT
	RIjSi/YgPxiaoxqD9f1QezRXnNi0r/ZLX4/bVeXZecbAmsPIOFWqWzFyxzWeHGmSBOlAPo6+bKN
	G46yeh39NJSWXuaJ/UeUbp34KytXPEG0UZDcHm+jDDps8r2B9tOoiOLNeOmhvpVIgNYpyiCKE17
	1tRAXewYYKVB3z1Rdy9b4p4k3ZN3/UPCJWqDfxtFAiHuKAAVbelMkywZyGSny5WNUNfo+r8eEVP
	bmmTksLo2FN9FOlRy2Ic48FrP8e7DaCRHSlC3httrVxo4D7kissiSE6McheZq9r45scm81PyYVz
	rJEKYea2CqtwKpdUW12hhWfDJba7B3WfJVDG6oq3MzmbIlZD1bLmRM0HdQhGE7mIJ+V0JTg0Lu0
	F3NwBzh6iRd9qWkEnbOr87eZuW3ZOt7DhPtgqmrrMg6tQm2B/wMx8NDomkryS5XA6qD4pR0Txyn
	08kG168s/P9kPe4NdgKbXIn5yiSmbGlCQ5fS8uW44zwXmhLUJbQvs5EiwIC5b07lCI1ePnFkyEH
	L03vndCYUlPItZsA8GQLqkKMoFEYRYM5/uLk=
X-Received: by 2002:a17:90b:5650:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8ba85dc15mr2163539a91.57.1796988709537;
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm3250972a91.14.2026.12.11.03.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 20:31:46 +0900
Message-ID: <179698870685.41676.17741813469007733657@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

I don't know yet whether this is a regression. On November 17, before
applying the workaround, my GK-W7X woke on a power-button press after
GNOME put it into s2idle. That was a local 7.3.4-based build with the
msm DRM driver blacklisted. Its DT described the 0x4100c344 cluster
state, but I did not trace which state was selected for that suspend.

On November 27 I reproduced the reboot with the cluster state enabled
on a diagnostic build also based on 7.3.4. The earlier wake gives me a
configuration to compare against, but I don't have a known-good
upstream release for this test or a first bad release.

I agree this needs more debugging. The first thing to check is whether
the earlier configuration actually selects the cluster state under the
same power-button test.

Best regards,
Lee Youngjoon
