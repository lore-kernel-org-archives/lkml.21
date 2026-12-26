Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316783;
	b=ZwscyzCRHIJJUcZthiJidGoNvMENIb0DuX3/odY+cpICwzxDA6CwrBAjrf0lDosS5lZg
	 mVMbzV4q+haqLFEO9EKz6zRhR+U7qmKj8ibY44z+TBfKP+/s0UfcEM9sC5QKvSkW22l1c
	 aXzegaC86RiiDp+Nmv/SnwrTPHB/L4pzZYmrynjH8VX3jZNFq9iZf39cqbi7UM4kvgC30
	 QLiC7QmCpjMWBpVya3PRTbx60HMt8kUICGAMTQhEvRmxtV6Wixigr38bvbmkCbC5PkdT5
	 ijX0uh0D5rkHy3bhWMxraPo1m56pK/4JE62+NfVc6Z3zjuqwdCefNeELiz7SafgMQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
	b=xc9u+hlfqaeKpiY2UOL0wbRDHu7jlip1dSNkIKkaOb0wLhI7Wfltzl8gLVszXqd/iZsI
	 1gAydfjJmPn7SR7+gnHNTdlcdA8OM1UYBBERUWtQ3A44Z1OqqoE61/XiWAZigVEigUMf3
	 iyyfQTVukxW5lXNh+MnLRDQLV51jMN34LXXv+17vJSC7M34V1WBN/U+uqKIJ7v2LIfNY4
	 7oKCGjrERo0HU6l9csa+TVtqaPj1I4FBQwnGTq1nlZVbeF43phXcxM0FMY4fzyDzQNFIl
	 ZDE+TvisGl0GRszulltAh+g7OG4YwkPYngN/eYAJITOVIupd3zyv43o3wSva25n7+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zpuGwaF0;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569BC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zpuGwaF0
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59a3761303so651866666b.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316782; x=1798921582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=zpuGwaF0cTGOQNNAOooe1b0j4Ex4DxQ1wSwioiMz0rD0qx2qayQFzRR1fXtFVfIDIy
         GHJxbCVvbJhytvoMjw+yUfoVsgjXyNG2+nDf8VMFc0DaTjVh9Nh3jv/7iywXC4NKVAih
         P13JDlhLtbHccfJa/QCRuJANWHj9/95nacnV7Zvf9NPeb3FCTwIxZnYImp9CaXAP9Yu8
         PKJWWJRfRS1k+c86koJpCKpcg7nQiV30nWwkx46M20Q8nr+Vodj2PpyjbfQ5ezd3uu43
         d8XoCebR6CUcEarEMtvZkfLR9TVDUVgSnhiiMiTEQH3ZoE/M9BybLgAgyy4zK5nh0+c/
         /scg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316782; x=1798921582;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=Mk7P6ooz1i1Pdr5KsJZsUmYGOT3gCHVtsq8QFPqT7NUMMtHtyejlNS3JQKB2EeD1j9
         BfEoTbvIE1XaY7RVceW0evTQPNiZFoEFwDEiUeR5N9q2icJL95C4tF8LSKux2e2afQVr
         SuftxaBHpJT8lsMaxWEFIjzLSP8crc0S07mnvuMDLnIR9FesblbJfBw8Swf1nXcjkrTZ
         UekLagZaYfhtNOzRBEnA2mtecoO/o+SmMkPVecK/cdpi9memBukCkMi2WHXMGuesCTOy
         1vlmunLwS+BtqPOpIvjuU2OY7/CgFuNfN5XGbdK5wDB4OnJEEjPGyDqJt1of6zweO+Tw
         s84g==
X-Forwarded-Encrypted: i=1; AL+hErH55Gq+W9FXtpVWnlCQAO6DwTqB/RNH4mIR8FPiJdTqQGtG8sr5YgVDHqeTtRV3qqsGqiZsbAxDMD059bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9IzT22A6jMXEeOW2gYKlQVgfWbi3c3lgj00YqHV54r2ZsSt5Y
	NVYrDSoKA5DdbAu50GTHs3Eqd/ntJlDVe9I66HEDgrrxjktQirtyB7LKdQOdFNB4bw==
X-Gm-Gg: AZFdTZdXSy61HoNuvYVrMQOpYwVquQFbynip53LsbBJkQGOrCgibxMrLXlWYhAOlsj3
	l5liGa58I7gdzAAxOo/RCKCyXlv3X24dII1VVDShXWdx+pjPCZwcGYvA/6K0sQHeb3MdSirn2cf
	+2ZgC548hxnbkycD8VgZFpaEIwth7FkzuYHFBvScojPfNrmAJ0e7+aq/61Y87jnw5vTMS/Inquv
	yk5ackPpaiO1neYfA0BOHrgbah1TdAp8gtWe3xCJv+eJTJXFq1zZTcp9Ccl2d3rWj/Ul/4RtTjB
	2RscyYMO7qiZ4la9UefjS05rTkbc9lid8bk7y8BSZ1H04rGFC8oppEHnyElrttyHUwhKujDvrHj
	zDz+WBLPjWYKtOM+sEYeWkuCJsTt66ggmO3a/PSZdBViCNz1+hMSiqmFEeoOhK9hrdS2UfckJ7c
	MyRHTlxoHpdpmcFtpKS0CUtGGIZg2llE+ovC0vgcokNAt5Q7L0SLaE4FCVDBYQ6i9oNZBwQpjHs
	EUXLWBpeVe1C296jkCCA+52saRk0Jy9mK7O9zY2j9AMUteSmgmlbdHf6ajHTCNiSEsUWh9k64or
	bcy9OveUxsDZS3ACqoWH0TgA2gLLX2EmB8iVF71grJTceFB7Xr/p2N90ZyBcazYG/1eGFuOT7B8
	IZ+3C9NjP6voHhFJTA6OHKM4FtE95K+JEQcagAR/TuBivMylZFoS9dxYoxm+cGk1pjPZWQXpA83
	sWUNvE9DOry2aAeGDjLs0S3PMacbyPSW6rQDZILpO6Rt8K9D6GN5qaIMl/cPI91bVRaU52IckRk
	YGnDKTtem3osk7uZv3LP02sbUuY17ZbTddM2IX5Ai+YfYTTeXyVLaiCn2QAhlilgEzENZpKIlT5
	1ugv9evnJu4RN81gHww6rSOQ0XCn54iuNVz0wIpg7AQiL4Kkoux0rPy8cJx6vIA4ooOmrxr/I1Y
	=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id a640c23a62f3a-c59ea81a87amr965544866b.29.1798316781607;
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm628778466b.22.2026.12.26.12.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:26:20 +0100
Message-ID: <20261224-04-1251956-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 07:37:34 +0100, Julius Bairaktaris wrote:
> These are RX fixes for ath11k and ath12k on top of "wifi: ath11k, [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
