Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162298;
	b=QAlhGWAz5lHtBj/WBqKbMoeUfImzxXvvIT8cZizGqCHZbj0ISl/HCNhfefUfV4sy0KXa
	 2wJnUCutFw5o3YF+qmFX81WG5a/e3BcWTxfeRNduDxOpuNuAo3z2nvDPLbGlQobnIUFvt
	 u/ZKGXJdj7mc87nRwP4GzV9yx1cjDQ5QWgcPA0MNkLJJyQNC17eD2iUWKO0Lmz1Fjn+NO
	 OM8QKpeNZ6ijtx12B0ecR0IKlwYakYoxW98N8lffQAD9jenIRZNnbx59ws902VRiCg2Xz
	 YS3dFxrV7cXia5+aM84jOFIH3zdJvtnCaJkhqL70Ao0lmy7KeBVqhKCpMLJsubIf0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
	b=Kdj9JOtaA2LUPvPkFQqnzDD6JtCb9RPm5fmbresmWmbKkaCyvE9t/MqGeF5WGhCGsYe6
	 FBSjQZ0Oi8WaeR/7RPau3pv8AtZ+gmGIHASjvcurCUKrI3bITL9NowFDIuhvBTVemKAUg
	 RRKNu3p43bHtKz7k8k8ctjTd8so+HKhPwcVP5M4+WIy0VCw4b/vI4TkJ8wYPP7fEkDqCN
	 SkPUHcPwBRKWRzfx5DYVqPXTDboCfJJbep0yv8hYaB6QCQe5FHf1ly5g9dPmBlY3SaPWd
	 IFz1LmpjKGy37IS0JfZJ2Mzq8wo9PfyxoSPLOw8gEk9QC0/TUYVtKbPWoHm0q5aRSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbBk5p4k;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3D3606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbBk5p4k
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2098811eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162297; x=1796767097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
        b=mbBk5p4k0lvw/hf0oo1mdiJLiqjRNRrqxnitNasNDNFy69Dj2sm+wr41igZ+0bJZ8T
         Edn4zlcdVnjrdAfzP+KPogSp772VJ4bDP8Rcy3Z0GpifExGgZfJerj2qVY9dvq17mhqq
         vdK9k3/8ekiBd/22vJrooTlqAFdt4/czKMuRiJ6CxDRzKc6gMgueREen7RJPAEPTylmv
         X54No/N1z4UvzWE9gcsbF4UaZxxtYq0PpGiPLuGo/LhFLIDZFiK26RrVhgZB7FQCs6i8
         rm+7m9oMrmoFSJ8wGi52oRoXAHPLWpvWmHhAxsoVOqveiozKYKvhWv9UmsQQSuS88Baq
         USCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162297; x=1796767097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
        b=YTe9Z2kXwTCAytLXbjDMf+ECwUzE+PECQqK5v4+4dFIcDzQl4W9w9XzKR9W9O3Luea
         dRbBjlNkOKuxaBrJV0gvSOaOPd/43XL25Yf2iBLD2nsnd7ibwqs0ViVkQY8WrZ0s/WB5
         wck57TVFe8ibrgYpX+vIWqJvEqBv5POMKMQmeO6XPR+vEasRfTFk2pAGlJAQgx6Q4/Gz
         Kj7Z+B9LxqhOpv4FhbbfD+8iQ3Yucnxo8g7C7bCATOl6Vos0SaKLkB3oO5VWYv3x24hd
         n5YTKwGfHQJNuBO/bEa34SnNVpy2ixI8dcitv0Fhhoog/tSI2CUdKGBWG9gk2CTxNUTt
         ckLA==
X-Forwarded-Encrypted: i=1; AL+hErEzuOhLMD+e+QJcRCBvLFHCnTDTVQNdXqYnKIhXSAlGoIZnAZH3wnv2EhLjhhVxu/h6xhgL4D0xJJgQZvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lwmqKpR0rhoiMhsmH2o3YNnq8yLRHRSpUH54Weg31TC+EBrfm
	pZFYAYDOUb3Yb2/L+7DfSdijtnO+JweFO7phoXBh3Yg8tQETUwELx40Z
X-Gm-Gg: AZFdTZeipO1XqkOOmYq+w18Z7jHlqc+IiK+9E7d0FQZzZFpNjSJ1BNDYb3w1ioY22Lz
	zEXLXuI16dBb6YjLZPs5uGgfU0R7f5SH2UlmH//QlTeo4oocn344RQh7CVSw9wi4PEbNhNkx6oD
	7CuFcSyK6uE2XdIsLoA3bUyEP/InznFrK1rqlC2wM7YLt1pRH2KyhsiUzyDYP1IbgfVqLapTfm2
	3wJGo96DBHJjt02Wck47IzryYnGN4eWCweufnL01w/NN4/lv34B+sGuLPskW/43j2o7TvKMM0NS
	IpL2S28p9jPDHTcxYQtieFULKTLfYIqZK+PDMDOLNXchij+5qcP6peMFkXDqHAsSTcYREmcjrwF
	C2twWcvGLlTmxrDvLD14HSURFDtNKu9Gn4Mf3AnEZo2rbFUTo5r8Q48HHmrIuX9Tqu2c1zk0rTc
	UilPdltYvGnkeGIGaCeHAFeThxv10qeDE1Jh0pXXR08JX4b8jGMf3+SohqeozyVN1Ui6loaAF2K
	tr669/MTwFPbH+/d7QCHfe5OZqEoA/AoiOgPdPeXrlSjzhOZk0Im4nxLi03Af/zc+j2ZRHwNC4N
	yu2Vx/2PzVdzvGaTEGN17XZ49QWr+pTQiDmM9xqZbuRPKEL7JrBpLDaG
X-Received: by 2002:a05:7301:fe91:b0:386:e392:5031 with SMTP id 5a478bee46e88-386e3925531mr18582434eec.14.1796162297143;
        Tue, 01 Dec 2026 13:58:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm101598441eec.20.2026.12.01.13.58.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:58:16 -0800 (PST)
Message-ID: <7cb89cb3-e4b0-4a29-9227-6da3c0c21fae@gmail.com>
Date: Tue, 1 Dec 2026 13:58:14 -0800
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
Subject: Re: [PATCH net v4 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: Simon Horman <horms@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261121004809.1690280-10-f.fainelli@gmail.com>
 <179557011468.3135.5568658065903608607@kernel.org>
 <20261201102340.GN804035@horms.kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261201102340.GN804035@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 02:23, Simon Horman wrote:
> On Wed, Nov 25, 2026 at 01:28:34AM +0000, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 1 · Medium: 2 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [High] net: au1000: unattached PHYs on aup->mii_bus lack mac_managed_pm
>> - [Medium] Setting `phydev->mac_managed_pm = true` in au1000_mii_probe()
>>    turns off phylib's MDIO-bus system-sleep handling.
>> - [Medium] When au1000_resume() fails, the interface is left in a state
>>    it cannot leave once it is closed.
> 
> Hi Florian,
> 
> I understand that v4 included some design changes in response to the
> Sashiko review of v3. However, this Sashiko review of v4 does seem to raise
> some correctness questions. I'd appreciate it if you could respond to them.

Certainly, will respond to Sashiko shortly and spin a v5, thanks for 
reviewing the other patches, much appreciated.
-- 
Florian
