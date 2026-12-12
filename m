Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072916;
	b=jS3ry+uG+ZzvYdyiw8RYTtvUUbRJOVfMU4ZGFFCV6eHCMSM2A+Jt9HC2/C0VVBzbKhQp
	 VxZ5L0C1AvGaM0TF5HmgLTa9e7dVXxWWSIXGt8QfBP74htYYIMmhlBgPLon3D0IGMJmrj
	 VkzxIspCQPlW14VF4doR+Nq5Gu2w6ENZf1C+sMlXvU62hDRIvr8DdDRAqpZqpihcwl4tH
	 VlPQNB/IUkn1mHCAJSu2iPaSsZt2KZoQaKWndnVYPxnGQn5rJCLjWm2f4msbEcVejTWQI
	 vZbPtr65lDKYUvUo0Um5jiOyyD33OIKmK1U+7y5GqWkwmfDq0GSSUfc7R8rq59gbGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
	b=wVMBAFngiq8zrn/Jtd7UMJv/jR6GbzHnUxmHA0RtvDX4R3cpn+yfc1AuAlGfjFgGy2/C
	 HuTqIiDTAIG7JTiIGFycE9+s7HyZg1PSGFipzUqNfZM3SlPJ0ASamCv/2hwz/JsUmCLdS
	 ayau34Q/SFVJSRjjPKsWYO5auFruFpwZ74XhzPJvbN2szB9nj/K44V/NCxS/bhcML3uym
	 UTsoqBYTfMGdn8n4lgot28qiW+QoCDKE45LHkteOymYDc7fx3CkXoRq+A1AwFPDEu4Wcb
	 IgVgv5lhXw0lehT0gs5srJMSvrkBTUkaOG+YYmVE2Xv/mwv5AHhoAldYFoThR/cEgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXdkCXsT;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B86606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B86606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXdkCXsT
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1302641a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072915; x=1797677715; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
        b=DXdkCXsTjYaIQY4JMYHLkUHG0byIqlu+P6Zq7Fvwq/SG0gGOIcWseGheb7JZRRtG5P
         FX+OMmKkQ4ROYTUH0xaZ8Jkck+1o4Spgtab9BUceJ/HpO5W9aoHa8m17dc2aJ7oLoh8W
         UL5tX++Ej6eUQWr8PzfYQHeXVpWzVndJxo7koowt6AGY6ps6BKV/9qK4uDuaH23Su04d
         za4YtU2129vsVZgUHbJunrPowbliL8Mszr5w8eyyfzbEold6QMXTkseAlEvDuVQA8pST
         NvVX23DefENKsYNYWPokkv24wyw9S05I2ANngIITJucauUy4/JLKFMtfwkmzJeYMiYeF
         c5Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072915; x=1797677715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
        b=uWUGxMXfut4gHC504UltVDwVX/2MhU1sz3CgY+tPK06XmmIrUcBYqkt7f4u1H3L5HZ
         019dwDw7Kes50htgncQcHU9ZQrluH3B6R2sb9BOCiogPLe6083eBdQCX/JxcXN6lnZfq
         q3jPjlB/bPkCjqyRbsRLlATR61TpTZi9O28atTKf7vmRD+PWdtnNIKAZqxvLN68thL05
         Md58AppVY79IXEkBWLwJ8BrejUlyQGvAY6gxdkZs+ZyfNLc91l65Z8uFzOB7XNsAEfH9
         xp4Eof+CRt4Lp/UifdvVQ+XKOqzhBQNsomW8klQcsHLA8rhdG24V2SIQCtdwOm5tiZ2M
         Q5RQ==
X-Forwarded-Encrypted: i=1; AL+hErGtgEvQjQ1KZh2cF47ZJ4zQqGeE/cP/3AP6/maVk/Lnv2Gj9ALD7pjbkH0mdGlpP4XN+Hk778ptmPKHSPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vmnNizdyYb7xMMqDm/pBacpzO4TtnL2VXv9jJexIpD7LBLtuS
	KNBSWEzdo+M3WmbaLlOlp5A6VbDU6weZYK+DSjbsAZF9VYB7SXZujzyn
X-Gm-Gg: AZFdTZfhDNUdKPtwOPZpOvRV0JB5UvXqU+2xhYBpRYo71Tjj9FzYB0R4F1kJl8nZvCy
	SWIO63pqiH4n4pYG1w6NjqWLrd9D7XE0VXuwMrIAyC+kX+F5pvMcsjLdSUnEYN1keAmd7ghupC9
	AlxJZuxQtlzaXqyjaSSc2R5CRChOA5zoUOyXRjRcExMcLij+/vWgQaHMBy25d4aAOicF0NDDdao
	1UcZdyZpWCzHmLw8IuuH+ubtlTXkz16woImacZgAAhSglbb+t5OQntmTXSTWWSfnpYbnIp0rh0X
	WBy/wWA5Q2c0DWOu7iJZLBxdfYMP/j8rwZfcx1PY2r/EsEA2ZytHx8Umkne9spSPHkqH+JLmWyl
	UAI7q7FeACRS7QzJWkP91j0tw2VDa6oLrpbddcngMViBIwC+HoQYE20A040vlKLNtWHPn6txI7J
	G5LK688m7cGfn//bSv9f9vbpQi0qhfrJQFWYNam9lYfxzR2j2HP76TmRWy1a7va5qBMmj2eEYEC
	TvtP8Q/LyuuspA+BFUu+ttSFinGrP5oQQnVHhweYQ0PdznFUt+t0vWPGVGLaLJhN45WdTuHT953
	7S1r9Kwrd9W9gkg2jz43SSrM1UZNR96y+9TDsdtee0HosRCEbF0DnYhQEOM3pg==
X-Received: by 2002:a05:6a20:7f8e:b0:414:a197:5709 with SMTP id adf61e73a8af0-4234190ad68mr515496637.45.1797072915457;
        Sat, 12 Dec 2026 02:55:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm3136917a12.12.2026.12.12.02.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:55:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
Date: Sat, 12 Dec 2026 10:55:10 +0000
Message-ID: <179707291049.2574063.406508289232208682@gmail.com>
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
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

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  i40e_get_settings_link_up() reports I40E_PHY_TYPE_1000BASE_T_OPTICAL
  as 1000baseT_Full, but i40e_phy_type_to_ethtool() lists it under
  1000baseX_Full, so the intersection drops the 1G mode, and
  i40e_get_media_type() returns I40E_MEDIA_TYPE_UNKNOWN for it.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. Hitting it needs
  firmware that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only (x86_64, W=1). It was not tested on
  real hardware.

Thanks,
Alex
