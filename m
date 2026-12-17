Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503550;
	b=nffvExb/ZEq5FrIIW6uNQIqHpnRxGN9Df9GDv0fVpZFcToeJzIUKA2Z4QNqn6rtWDQ9X
	 HCw1zK8qpOkpEplmMAqdoYBV+ZNzbSwT+MXvKH5WKspNMHlQLkcwmyaonVO0bdA9b4vj1
	 tskOXNmEXZa9BO57dmXvrihVFLsn+4UhLA9vGJTnt2AGQtDyrsu0VQllpptfdJWahrmkk
	 JG5FNF6kdtlyEhFdYdiQgN7JFAzoAHWkay3H1AI0X6WG1DHrNvCvBGRWz5psZUitFpuP2
	 CQ7/jl2M4Kb+IvsvlXeD167pKofoogYUdCj8Eau2g4jNEEAH1Dg30fvwss8kvZEOkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
	b=ijAThrAamEs89xsLjuerxujRTGBUB0yxy6pT7/OSTbNPBZBXVx4Wd7DWin2FDhdWNrmf
	 SBQxSL0NXm8AV8JVaEUNKrHB47wvA25OuIlPeFntF0FT0Zjwmeb100rrVQ5MdmmFFQ65s
	 DU+OjGAXHqZqvtF2Y7eNJX23wIfpWET1recQv9d/RH9u+/d1MPHmfiYR28BZCq/T0cdDr
	 osRAJPuGlUS9RPoqCFeNYaUnjcHKSG6OipK4q5m0eGfL/YflKgioQ2rN9B3p+/ToaOli4
	 DHKMkPshZfhIAo8uglAZSLfq6AsF+vJ3u5Omi3NuP7NWE3JbFgieZy5r1lbgpfm6Txw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibdMsJS;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39CD606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibdMsJS
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so252681b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503549; x=1798108349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=iibdMsJS9qeVY7FC/WbQ2phj2d58tahsYgMg3PuzH+Qbx4MYn+xMUHadX125W/puVI
         L/N6GbLc7Omq+JccWADuOJWEDJsjYB2f814lwXOBa7238qHlKzXNRONscM9sQRejqBVp
         V8c/z3epSJCd6YGwmVTFtDiFNEbbuvN2IvLsKRMS1BqXUZ1GLhKg53zWguZaTkBoB8g7
         epP44VNy94rok0HzYiGR9TnDx0FWDVCQaPclHU4BqDDU6pO45Z8CSIf5A6DbsSAQoSb5
         uWLddy1WhqKNzdjK7bnnbbIPFNbcPYOfLUnRPdMf9qa43QtH3v8GpC+erhuqzoRoIeCr
         SEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503549; x=1798108349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=vAjAIpZZVpacUo5ynkyrxgPbWyArpVT3UdEP969u4genOPp+Sdilm2AQPq2hNFVc7k
         Byj9bvVaSc0DvArkTq2aEZIdzHbqPitepd+QiIpokSExZuQHRW6v+QZyTowdOU1p9cfM
         /wmO3xgMu6FZAmR0L2h1V6JXeQHLwjQ2oUicDW2I9gHsBJKCtZgefIRHQC4LubyvYZR2
         X1d0v7bVHKsGUlqUgsuW/QujWIwH5Jcn2GQwowwgmM+tGe/b11wj15tiAo95NKVd7qjc
         LvWaHrGmx91PkBAv71ImhamJCLlqV/216cxlISQFHT57C6tXK9cPUrhLq3JPaRAA3Nzl
         6f1w==
X-Forwarded-Encrypted: i=1; AL+hErGae27Sg3QZAfI3qjjC/GsWXfs24trNPUEm3nVyF664Q8sHnLtYJonFzMshQwi7thp5CLi/xRLLDhoQMEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF6Tq1wCEiyr5ezS2zVbSNVSsoisGcVgJLWbPhKcBMGyAQ0Ont
	cRz/TiBgx2/I4GnshIgjsnmxdoL69CuVbwALWEad+C+Y7dHxUizrdwsi
X-Gm-Gg: AZFdTZdHG2P4jJgc0m3bXEyH6nPNxsNGlcG65Cl/V2HCLHvVSlteyz3aMeJlWzoJAQM
	hz5IR//i683m+cZ39oc4zyeAsZfg57iHUF6C/9U8JE0GjudnXeSD2qFLbL6J1Q7TbqL75OFdP5h
	vPO8Eb5Y0JpyOLFJr5gWh8LswhLMqvvgK/eLvQGhf8530OxJLe0qBNxLbdleAigKVFvQN7xP3Ga
	ybcoiAUCCH/Jz9xJlNBDw/YgISDSwBZZG0QTW/58svDk3pb5+YgM5uXkl1T3T5F0tHwNaWGl/uG
	6quqmOnltRXv24hmnbh1Jeey2uE613m9YDpORxNV2un1NDl9zVrCTGzg7qnRQvEntLb+H5OElAj
	KjeTHPrboT+pzVhB4KhGU1RTXLDFMAfTfWy/E69f5lZK4G5+tn/tEwi9vLthbo1De308MBYRLxP
	WMtGAWndHhdQkSXEmAKth+VEdG2eDZ4q9k29I6iWIdc6efIFyIYKPl3FzzbhVtcsvIahEzUY0rc
	GrNKvoWWEc5ppbxa31uB3FZ5DYXjIguAKqTBxECncmHWQ++6COJzbbtVekw30xt8QOzOG5f1AX4
	j8oaYtm5GwQ/uRr24dXYykbiu+viO21jFbTxU6WcITumZuqP/Y/zRhc=
X-Received: by 2002:a05:6a00:bc0b:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8f210f10b97mr1104014b3a.36.1797503549313;
        Thu, 17 Dec 2026 02:32:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a597247sm7752061b3a.45.2026.12.17.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	Richard Biener <rguenther@suse.de>,
	Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	Jeff Law <jeffreyalaw@gmail.com>,
	Kyrylo Tkachov <ktkachov@nvidia.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	gcc@gcc.gnu.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Thu, 17 Dec 2026 18:32:18 +0800
Message-Id: <20261217103218.2626381-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayLAE2gDYMPNG-i3@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury> <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com> <ayLAE2gDYMPNG-i3@yury>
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

On Wed, 16 Dec 2026, Yury Norov wrote:
> Tzu-Ching, meanwhile, we can switch compile-time users to the builtin
> version, and switch runtime to the more efficient
>
> 	__asm__("bfffo %1{#0,#0},%0"
> 		: "=d" (cnt)
> 		: "dm" (x));
> 	return cnt ^ 31;

The builtin works with the xor too, and covers both cases in one line:

	return __builtin_clzl(x) ^ 31;

GCC 8 to 16 give the same find_bit.o as with your asm.

Please let me know if you agree, and I will send this as v2.

Thanks,
Tzu-Ching
