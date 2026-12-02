Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248587;
	b=VrMvHIR0VWxYQkkES+y5erZgq/+hdJtrH+e+Q7pFJDNkzTBFM7f8+fTHC4mu86Shkd2o
	 Siyp4PVJLmX9WwmGeVFAtUuDZdmf3NWC4QBD3gSpl+IlNl/JZ9MYvLibkeLOVDwM8zWwl
	 EqStLRXyU5qKDwjamqDM9DcwhN8EGTcRdCI1WygHFYXBX/EF1QA5z01KpMHWqLJ+8IbWT
	 YVsZytZ0vf0x76gbDRrvmwyAjRVz8HlqWb0rss8P8/KF+0c8K4siYbdjcpDZNkEwR3za/
	 0LYlSxtHgP4k6PQ0HovHdNUQXymYBNAYt1nIramJ1Fe4EcbmyPsVstbx3y7A6FXE4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
	b=gMwShBYE7i6Cr+SPPvfMgw1pytnpLNRQeCmw6235RN55Qdxc1w+MybcQXdTHnlSuG0Ec
	 PrKrMYfyogsrDUPvIX3hZxrQVu491V/WudKwR1rh6tIsHgye+sd1eCsyRh7+FQSZvUhEU
	 c4i5Lz1Hjn/U5089oGVet8cGn7gdxK1q+Bjti22GGfLb0gi4aBYmCRUC20F0LmjjWEpTv
	 ShbSOX7coSdk7sQRmonE4x2m6TYNRNMVjV9ot+dkMp6gvh8kVZx0k5SHTfRdNpPgBg8OG
	 BhAShlyM3J5AfSsODilIlcK4maiYNeix5LkjNNbFgiG07G8UIG3NH2xvgqFRgM4o6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAUFHHXZ;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70362606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70362606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAUFHHXZ
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-6f9b24c99b6so4162222eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248585; x=1796853385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=lAUFHHXZulwopmbuFciuVYFpc6Y8Feq8ezqb07du2By1d7jWL2EFEq90T9QV67kjCO
         gwRQECersW+rmcJ6o5yNjvJOYMCnj0f1UuWv1aQHOciYjJ0oLtuJNiA1sWDmSU/0h1Rb
         og0tq/SBQ6ssI/qcp7xhPSpMrsgOB73wt+vysbhTruEk0PQayHE/5quLgy/MfgAcuPYJ
         E4ZxzPPbckkhqtBe5R8irEBI0VABE4DeFhwi+eeyHG9Vb02mhcIicJvyPOoxdPGk0JIy
         JRMfi6sxmfa06CfPb2reliddbMNMGcxx2oEBWZ92+c0J4FVwfxpGUZZ5QIKCyqJj1KOK
         qzyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248585; x=1796853385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=y7dFuvadV9np+ud0LRdqPPVKWu+BWOJnklDjExQfHnhHfguen6kwgIQM51sRdWaMSx
         ZoyX037ytj87qyiGp9OBJf21c1Ktoq32/LQfZJKVg4t/cJF3z33dhdQ/LRYUoKLTo3wg
         ZvZiD6f6NXRGz4i+hqD/rqLuiK5aaCXzElNBDE6ONAKaQ9x9AXf3D4IydvTne6/uR+aG
         7VMaUOohlO/Fw0h2sKaEQVcW6+3MowX+KYVShkphPJq7TXJH6T2c3XYRS6Rn4Z/mh17q
         Zt3C0EbW0VprvIwQL9LqSJwQdwqIk6hXDvSCMAI+a6zNog6m97Nv0yuZIdwlD3sp5Xek
         GpTg==
X-Forwarded-Encrypted: i=1; AL+hErEN3GAV9TxcjCV7G/W5LX/5lq6W/S4W2S2RM4OziNL4mtGsKWiOo9q8yYACSDZlkWV7kh/AAyVsBYjtt2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lND4e5LAnaON1cqD/At79H0mHuRyCMdr7S1XC6psvSK8hJJzZ
	vb9QNH0i+1LLK/sjWVOPLMW0WBG2MrSqt0K15USoK5oJkhb27Z7LAP6w
X-Gm-Gg: AZFdTZfWzxy88jrgytXpC5ip+HUmRDauCFhQ5MuVjWRoA+xwl4rV4ubt5PPljY13a+Z
	PGLncwx/ipHN43cbBQB9U87sfGqAxBuOz4DKoxvSzgyzlt9frZUgJRH0UlkELUr/UuT4+YjLtKm
	dhVuQiH2JQJOAEYSXTmJQQ1Krxkmx0e1Vzr6jI9UQxqfXAGZrW5rMC+MLi9xWs2F/kb8H1Qd2pp
	LR0XRxiRz7f4baCRQzWH7VtEdzpWhioD7I6qPSggHkFOLqm10FJnefQ1W04DdqZwkonTW2za7pC
	VHYNjILyj0DjWKtU0wPajg4XmcyQacfSRHrlHZPTuFRhg088zwvZ42ZeqEaEGysLYtHUoT/pGLf
	e9pYGjje9W5y5NIzP7wI5yt1VtwC5TlJ3XO3y5hXxIwI2YBUeln6npthsofX3akcN/AxSjAoTRE
	WZ6wlIBW8K4mp6EVNFL9huypypH7b6tIOVPkmT6OY94ryr4Cspr2+b6xfasUA2TyqKL65FQ7bfr
	pPe9L6Iwh/lXZAHDOistACh4XqQI1vxflSOZx/uZHRSlMccm/LPb3UgCs2ZbPTh/SvgxdB98UfV
	/TynCuNt7P7n9FXH/E5XRy7DBmpDgjPXSkrETuDgLmJ6sTc+fbhE49+IhXdu1/wm3C0UAyJrM7e
	fsptUk3R4G8fcbHYoYw==
X-Received: by 2002:a05:6820:1c93:b0:71b:d05d:6a43 with SMTP id 006d021491bc7-71bd05d7e58mr4195659eaf.7.1796248585352;
        Wed, 02 Dec 2026 13:56:25 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm35672249fac.1.2026.12.02.13.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:56:23 -0800 (PST)
Message-ID: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
Date: Wed, 2 Dec 2026 15:56:21 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: akkun11.open@gmail.com
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com,
 miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org,
 wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261129014745.3375923-15-akkun11.open@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
 > Migrating the MT8173 infracfg clock driver to the common probe/remove
 > helpers stopped using CLK_*_NR for onecell data allocation, causing
 > a out-of-bounds registration due to an missing dummy slot for ID 0.

Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches 
and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

Without this patch, KASAN reports an 8-byte out-of-bounds read and write 
in mtk_clk_register_cpumuxes() at boot, just past the 120-byte clk_data. 
The A72 clock can't be looked up ("of_clk_hw_onecell_get: invalid index 
14"), so mtk-cpufreq fails to probe and there is no cpufreq on any CPU. 
The A72 cores stay at 851.5 MHz.

With the patch there are no KASAN reports, both cpufreq policies come 
up, and the A72 cluster goes up to 1.807 GHz under load, the same as on 
7.4-rc5 without the tag.

8c9dacbf42f1 is in the mtk-clk-for-v7.5 pull, so without this fix MT8173 
boards will lose cpufreq in 7.5.

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
