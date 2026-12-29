Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553925;
	b=cpcNvT3aHODhqP6LS5pMS2ITojqE1G2fUc3KePgqf2RQVHS421AyWW5iDj2xA+Zi94Nj
	 57L8eHItUqwcYYF/C73zQ33EJbJGV1wRzBgGHgCJEc9JBrNhn/2ir3rt37U6oDh5yOs6M
	 6ezL8fMORnyV2cU188YI7Mfd2wJVMxxtm30Zhvi6dBG0SxrRF+4+ZsPxFVy7ibp7S1CZp
	 p6jNxgousT2bZDK5MIhRCJY0IGwAlqeaewbb188uiYjaFDAQmlU2xLZBKiIFWEsy9QaJq
	 dJNKq4ssqcbaZGxNUFBKUHDmtMV8fGzJsTXPqKmULgkTQz5ywxhnAhigYKix+teL55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
	b=oJ6PGDaVckHFs+VkHF2hk2ynlCIGKIIFOhIMgrMaA5eESerpxqjDYEEQzNQoAgCFSiK2
	 DIsnr6PM/c/rkFCU3R32pNQZpXAN8wO6MAyz5oOrfWJu2SOLZAWGjsZ96TBJFMOTg0ugO
	 NyxSyHWVhSsXei1ZtBDWPgQaUd5C/lTrd/tHvQzJQ/tNuCMZaETGtfcFmrHLB0nueTq85
	 Pi4pAxLOwzUOYPgj6rd2rF6wTCvhevzJgdmjL8WKV1ukuYqaRoOUzqz6bk2F6uojcvZuE
	 IXad/Wm6SMRt5Ry7+O0u1WvRDB1yMbg/uyspu450OC4iARxAvzffyj5Rd++eTxFCcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eb42EbIN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF56606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eb42EbIN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3809563f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553923; x=1799158723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
        b=eb42EbINp9JkYrif0D2lIy0qMfNc35+3X7axFttHmDtawbIYkuWgtfQGdnPQZ+YJzR
         vTwLDl7iNxwT+0T170M022bYGTX8g1681pEAsKlane7jmWEH7nMGZBddZJYNBMSUvgtr
         BRgF0oNCoFnteOselaVR+bodiYsI3WF0MHBJWtUv7FhPoUJj/WV0tR8IX3Edm2pYtWdw
         VHUBg0GnTmw/FTPW7o7cuDM07zI78dzT6V36TuS6qoOkoCfQUxGgm81YidVNcmbqzWNh
         kUxUwCoBFoEEFsqXqwA2tpy3wDmAqRyKjWSITk93PiOh4GCte7z5kC+wjSP3yrQwztYC
         AYMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553923; x=1799158723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
        b=Dab1US1fKbHjOJS/3fzuwjXOXaW9Ej00fcC3PansQsvUDm4wgAl0KZrbBxrbwgdXTp
         o/5DaAqVXTK9AcA9L5gghVfHEIrH8eZRQXoGeCwPrUZvZXamcfcOE76SVGonf8hf6MWL
         WMES7mjiQjxCKg77UYMxNeRsErE+jSXjY91dd2re0wBJvCjP8OKcEFG5SG8tafAPjVNt
         YUV0rEfSFqYXMCYGYCMJ5/9xT2TjQ8SOh7q3okfb4O7mUBw+/iuL/qxxr8zJ7nI/aXez
         eUue1U53gR70DDIeFLang0PMq8HCd8NnIglnMEB+FmX04iB1aPScPLFzbp8lcIY3BoF+
         nTIA==
X-Forwarded-Encrypted: i=1; AL+hErGMk/6gaZyiqcesXCIZrYTh527/Aolyt3edzyWX+nU5YT6KYtOczcpO6kd+MNSMtpbR7QYmYSyPw0gDU50=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXvaIoojX84MfgCTNK7NAFgVP6ASwfYa0sactftu0xhXHKoHsv
	ZkutRvFpEgTE17Fs/hu8uWboj1mAp2LoZXL7j88nQQGkMyG4MV2Mqs7/
X-Gm-Gg: AZFdTZc750P0ZOrvLi1csfA+u+WVCdNncRtMMi/pTJ96Hq5Odb+VAoX51oiCNkyqjYP
	+fzrcCyIOnjgtiwkHKBicTc5mgVtckAZ0BL7xzhTVya81g/tc9PMVKz0nV0lXCWRX7qeuusL/hj
	YTFDfqgS0nfXShk8k9FJn8Rctk6BlqxESyBdnbMpWbFBLdhpK/pnDezLhY13+CHZ4IjrWhw5Tt7
	hsCcgqVPio3HAfD0eWxRIv4RCs+WihUoVEpeh7azVi+r7gmtZgA+zWihS1dwvbr7UI3h0hSSaHf
	ZbSiYDCxoEBkwXONjIKQhTkfGqJtIKbEYcUBKzuSSu1OGKzEdjGkivCwQwqXzUl+/gxu8Zzhq2/
	L9mMt5WjWOGpW4cWEtE93Fh8n1G33xO9KNf9ILPXjwJLLer5OdZ84Eadf6jV91qW+4dxpNsRyoN
	NuNuEL3/ObUkpH5vjvd/bx2lcjXkSe0ptso/hTVGK57lmg1Jk9Ff3FBzH0gwwuBb357ry8mlz6f
	uBnYfB86zc0bWEWD69wSGuKkPFyOGiVEm9LMRcVF6KW2N/OkHi2ueg64/zqnXENfUuK0Kbhgvhv
	VoDLhnABvzrMXLAXg5YukOdmxHMV0UdpsBAAeQR9jokykHSqfmPlAuy2SOlvBQ9TKlwjxaPn+En
	yxZGBJXRbjAL60hIuc4Ev7J255GuTnvy1P27T7jrNYG0eV6yRemfX9cIpaLboCSr4VTtkaaHEax
	Pc6uvy
X-Received: by 2002:a5d:5f56:0:b0:4f1:5523:1c3c with SMTP id ffacd0b85a97d-4f155231f33mr29852467f8f.53.1798553923174;
        Tue, 29 Dec 2026 06:18:43 -0800 (PST)
Received: from hp-omnibook-14t-fm000 (static.196.44.245.188.clients.your-server.de. [188.245.44.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm44915646f8f.41.2026.12.29.06.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:18:42 -0800 (PST)
From: Alireza Ahani <alirezaahani1386@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alireza Ahani <alirezaahani1386@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add HP OmniBook X Flip 14-fm0xxx and use SBCO mode 0x04 for auto
Date: Tue, 29 Dec 2026 17:48:40 +0330
Message-ID: <20261229141840.765861-1-alirezaahani1386@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e60cc9df-8cdd-435e-68f7-ede511a8b728@linux.intel.com>
References: <20261225204646.762103-1-alirezaahani1386@gmail.com> <e60cc9df-8cdd-435e-68f7-ede511a8b728@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 13:55:47 +0200, Ilpo Järvinen wrote:
> Can we just change it like this?? Won't it break things for some other
> device?

I only have the DSDT and hardware for 8D9F, so I don't know if 0x04 is
safe on the other boards in hp_wmi_charge_control_quirks, and I'm not
sure what the cleanest way to handle this is (e.g. scoping 0x04 to 8D9F
via .driver_data, or something else). Guidance would be appreciated.

Thanks,
Alireza
