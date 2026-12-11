Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033420;
	b=iCmje4QSRyvI8hX7ZO5jhEPJdbtL5BoDKD34uGNCgomp5n9Gl7I7dnLxr8nojuVroGSt
	 Sa2tSmCYMJFcYxs6/39pKMHKTo2+149dMgOzrN7wrvpAvJR0ohJO9Wenk6GeTj+co/N9l
	 jnbU7vuPswb5tJqKwpdA0IP4zzsr1y0UxhDQx2Rhs4+0AIRtYnGBA3iQwKDYYiATuks2I
	 R/NBxiD86gOAab29mZlOVVsu1VBcVx+P1ipAEcCkDRPYbze3ik0UaKIyWuONtcT76eH1F
	 o9lDGnPiCQ7LJLRsAQuJ8XAFSFRY2t7MCYdN6ryhNY47FgxptYzlwWbCxDw3nyRzLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
	b=ri9WePtFydHfBLp0P9ZfNmLo1S7DlLWYJ0kRfTymG8ou4I7lzu2BvtWwL/sl8g6KqR9l
	 hswkUI9SR4ZGRi0NGl6oZRVYXkBlzF/zNb9fM+Mij/X+BrmKnIj0ndamryBdkI0LfvBzC
	 fKHNUpNoKy9P8N2/M8DXSpt4Lnfb1IpcSx6hja/cIa/aLhgEoRHrcMONCYnrFr3ZOSS9X
	 4KpYP9WFRPg+3r0zygbnkL0iVUeprH+XfJxaTGa9qfbKAELeFzLZhf7EDIb8sfMozXoRT
	 GWp5FPXKVhxC0d4VqTKuj4FVwPtCEWGq7s+pQnIeB3G05EADD2LMVfK4DLA7bVmrKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MS8HoGtW;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1313E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1313E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MS8HoGtW
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1139707a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033418; x=1797638218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
        b=MS8HoGtW5gxE383y7TWH18uTSQvsNbDf/PK9mHOY8VCXSw95qukbQQUxICf/t1gl5f
         RTkX4XuCKO56v8EetyvnWl/LxCGy8qeNRaWvG/D4QkQYP0CgJ7xQoL5u5bXpFB96cgnk
         HNcMIJEVLWP5cUI2CuOjv5l5KdL8aOpWSUfyzNY8c/0BrSMQ+V77laJ0UyJUKoJ48GDe
         py/LPzLxRMwMtyvNajuF8fI/kcCKzaeB3vSa1Nw3xsTMptNytI3uGzSWMnLFFePlRTRx
         hRnlWALWrGFfUziMRs4V7on84zs8I0i5b21A7H9YPoc86Gfm6ZhlNs6XV6TI8U5T/V0r
         QvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033418; x=1797638218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
        b=mvDOFOBgrXiIEtS26xUZlNQ175CHVTUULAjAVt0vmLeUjvZduzSA8SnWQ7w2PulUEY
         oVuG9tz0oEzEtThN73sdwFUw37GAu1EtQg25KATv79RHYp59E1KJvn38qrIK6fNRhy5p
         t9hez8xrB03MYkprys3vxf47Q4o9eVYaDXkmJYpkYClHJA4GW4uMOU4WsGZGENm773sX
         EW3pJ9CGGzhgxJiUjlLuCRGPKRs8ZK0DD1o18sOds8SXncLgiYvTvKn114IOBB0cnqYJ
         cfeUpUar7CvP5Shu2fHq/IM+y61oXQZIfBVofSGg1YteNrzkDICvURESik8wOWmlx5a1
         wVng==
X-Forwarded-Encrypted: i=1; AL+hErG5uDHMda2UzWa9QpGnPhUqkvMEml617zErY5plCKbgi2IucpbEgOEM/Pqk2HYvY5FzB3otzRZFbLyDoh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+mUqwQr/EWy7nU4+8Zwhkx+bld7z1xGhc/H9ayTxGPIdiJxEh
	1prRrtZVeTeqSENyK/zdMwEP70E9D6DSUW3nNCa0u3IPJtHM/dwnhWzM9CH1OWalqIooK827Tem
	r60ua5szlRBnxwNA4tu16yi5PcxUzz02MSQ==
X-Received: from pjbim13.prod.google.com ([2002:a17:90b:442d:b0:3b4:51c7:396f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr169324a91.24.1797033418267;
 Fri, 11 Dec 2026 15:56:58 -0800 (PST)
Date: Fri, 11 Dec 2026 23:56:57 +0000
In-Reply-To: <20261020153449.419646-1-tiwai@suse.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261020153449.419646-1-tiwai@suse.de>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211235657.983689-1-rathodpriyank@google.com>
Subject: Re: [PATCH] efi/cper: Fix forgotten type check in cper_print_arm_err_info()
From: Priyank Rathod <rathodpriyank@google.com>
To: Takashi Iwai <tiwai@suse.de>, linux-acpi@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Takashi,

On Tue, 20 Oct 2026 17:34:29 +0200, Takashi Iwai wrote:
> In the previous conversion of CPER type to bitmap in the commit
> 96b010536ee0 ("efi/cper: align ARM CPER type with UEFI 2.9A/2.10

Nice catch -- with UEFI 2.9A/2.10 allowing multiple error-type bits to
be set together, this stray `!=` would silently drop all the bus-error
details whenever another bit is present. Everything else in cper-arm.c
and ghes.c already uses `&`, so this wraps up the conversion cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
