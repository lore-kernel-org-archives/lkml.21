Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817214;
	b=uLqHC/em1AOqxSilyBTBK9nch6N2d/13OrLGLzbmrm4J+rhrIqim7LvAEH32Tx/r1pH4
	 lzDPFXefiLPyPt1JO1s45GOVMMcixQ0k7RpzohpUV+/Jn5CLsWLZiml4dM4uGJhGwuE4L
	 9xPsZ9VkS2pZ7AeDevHrWb7OJua7nR2S0Y2YtrYQuPzLAEszZx7nh36z9GfKEI0axs5nF
	 i7FOXanZepD1AF59Z17FGSw7yK+QrZiBh8iZr8XtCzPWj7O/DlBAuwffkR1fhNvkuDZww
	 GUi5uGsRLj+s67Md8TU8eDFI/xqlVt457cZ2hj706SIFPThdm6ZV4vjUSe3ZrcZtzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
	b=ndwLFAglVW6qHQ+yS+0TcfpmQbnfNJmVxor+lwY1uss9xZw1WsrHl6HvWaOH+Q+nia8W
	 pPocJ6qVeRsGXebRo35HFud+ZpY6UDv8H9Xf9fTGW+ngRlyZkJ1TKlV7q7Wn7yr/SHFft
	 WB9udYrRUB2r2venobHg8KuBkuIPcAnNnwXkxtknhgEQidhCLDAIjiA/pmEj5J4p07gIO
	 UZtTgcUwBdZXliL5BS1f142ENjNCKjwvonMVnb4ro3TH1Wns8G4Rpurxh06rTuNddGtFF
	 06GCHRcleSup368gLJAXI9mUcPMCzPyJDL4cimaOIhieUIKmb+lRIISgHyQeCqcPgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbzm9B+X;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5D6606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5D6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbzm9B+X
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso19588302eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817213; x=1799422013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=bbzm9B+XdLHPHsYri1gfrGaLS1dRITZnLW5BJ64o+ldP6KLMudgTdAoqr7izREIRDQ
         wKYZAZF1d0SN+L4r9BLU5z2iLu8MOE661YGuga7uDV/yTIIGTRPA27aa8PyQe0upVC6Z
         ZDmqnvjpawt34CKX8c/q3BBoyPSxiMXERm4VBXWhd16Me89tbydbxNNwbMfCujN6FNBF
         BdIhjlP3AsVpvxP8zYN3bW/m8nRgeS5pz2nUKSnyrZ3fa+8Cixh9LGqIpO5Uml3HkggF
         BlEJasVH/PJS29GDbfcDh8N2KzEi18pifS4axhr/Le8EruZK+rUnvMfn3pBztI4PGMNf
         Jyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817213; x=1799422013;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnX/ZGed1JS4Rq6yb+f81RrZ26ZkkFvZbj+g5wxHCEE=;
        b=SJzjjcia3bDFJ1M3R80KWif9/Gm/HGj7xJl1Pxzyg22rbkSOo22QF5a/vQhAYyy9q9
         jDCIhNDab8P90GOL6wmH5BuG9nljyvSBUuzv41MgiO1qlYEXYG5SB1Pgrw5N+/Uws0HM
         5Y2OkbevDN10qmrLNBnIDPzl6+Jlex+db+aGTGBs+Xq5tau0FyGTPhoqwSEtZZm4QPEP
         jzwB9iZUXckwTsb68VG9y8Mrw2ZdciF6LzgoO1Of8/cSo9IjqgTZ+ej+6k1KM/maLXXi
         oFaOgd561LRyn1ku6mJG71XpUKvr7fT+wNQbYMe/MsBcA56ZsaMa53hoxHvEX/OYZp/3
         ei5w==
X-Forwarded-Encrypted: i=1; AL+hErEeaANGRUdQKsdoa7qY8SPFOtaqInm76BVDGZ6p12n9qwrXEfu3tDfAvAOE2WntzgGpUJBzXvzDSdWEbiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGuqiOGFKAunUUg5Ai+VuS5TaOTlecWUaklzxPq5VBtel05Se+
	GNBRKlcU6GVR0lGqvOimswFupDYp2ssv3KZ+Nb70zzV8Ogci9quAecNP
X-Gm-Gg: AZFdTZe6UCR50lIglfPf78aXJ9shgLSU1n9tg3rXdeXAT0z3MkoRVAvQC23DFWnCPeG
	SXxwWOeZWJmKpK1hpEuye+bKYKFb6j1oizI2fAbF92+6UISfUg+tbVye6Cs56Ss8zRMescbC6Km
	SrAx7HvTcM0IudRdQSYXEhTZeZXZiig87TeAVa0INpSXFld2wX/tvxZHUnvsxFy0h8l4wmdVmvs
	AP0TrYARCy8OXlWhHnVXhZLVt31MJPD5e7pwLat9cH4zrypaVCDp0FLbT4VmY7v4gGF955F03nP
	z8PPO/DbLIKv054plPbgh25PnWjhJZF8wkFYm0Ug5mzEz3st3jcaW/f870qlmN7yQVt206o3Ne/
	KexD52Ukjk5WiQsZKuhlXZqE7wB3iVQrdPJ6MrHWNw85+lZE6sXgmLuISO4pn7ZORRock6z1XWA
	WQkwOoc3EdPf7gb6a9JCmqcBtLk87BAJhjj0YGFeSSafv0Qq5okGewZ2lvHMOODthOBuLwJ0WQP
	IDHexzxq7l+RuYgcPgkOEHw4qpp0wmRuvoMFVqbUDfpbHiAzZw3ELlYyohRke04u2TTfafv5Siy
	nqC1Pj/PZW9flu+3tPo/eCDqxXkR7Sx2mlNS5V4qmqFd2uASAuCXhgETpi1HFNDleyBeZSpDeiU
	Ml4Sas0nZedjDZdYZ9ptM4dg6kq4ckARfUta8hg==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr36787760eec.23.1798817213322;
        Fri, 01 Jan 2027 07:26:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm100863253eec.1.2027.01.01.07.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Fri,  1 Jan 2027 20:56:45 +0530
Message-ID: <20270101152618.a614ac682bdf78c4@lapis-mainline>
In-Reply-To: <20261231140309.521956-1-sidong.yang@furiosa.ai>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com> <20261231140309.521956-1-sidong.yang@furiosa.ai>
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

Hi Sidong,

Thanks for looking.

On Thu, Dec 31, 2026 at 11:03:09PM +0900, Sidong Yang wrote:
> On top of it, this function has to take
> rocket_cores_lock as well. rocket_probe() already holds that lock, so
> devm_add_action_or_reset() would then deadlock if it fails and calls the
> action directly.

Right. v2 has no devres action. Each core's devres go into a group that
rocket_probe() releases on error and rocket_remove() releases, both
under the lock, so nothing takes it a second time. The lock follows
Arun's and is now patch 1, because Sashiko also found that two cores
unbinding at once can tear the device down twice.

> My "Count a core only after it is initialized" [2] conflicts here too.

With v2 that is one hunk in the error path of rocket_probe(): your lines
stay, plus the devres_release_group() call before the num_cores check. I
will rebase if yours goes in first.

Thanks,
Utsav
