Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883491;
	b=SUFbh/hpH7ebJyXlCh0h5F+P4Tb3iKOOXQ3ytBaoKNe+PZiIv9EnU3mKIKxSunGWCojT
	 /YMav+rCWL7bGBUUQdBTnlKy4c1G0ghUBt6EyaNoD9F+MTeoujJdgrKV3wIhl8s9Q6vMX
	 /RPoE+1NEbg4MrmQ9GXTBZEmC59dUqIdvNb6EDdMg4qPcqW2wahuv/O/epFej/rDHziA1
	 6ehLWzH++C2fieLQIvPe5f+4lZAJ8vyxxKcWwTiAj5HyajDKDJ99grttfkBrAZZDE7bqZ
	 gey8O/uw9OPFSE1frGLJ8hayREOUnxMokWMWRXtYigQGa9tLuwq8ipzwURWYx4FB53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
	b=EA/0gRFtr/ck+gDwamUx0Yr/eN9zUyXyWsYtlczeHxsnFEDeE9ISjH2vmfg9jaMHm1vi
	 CMkAxFwOH2F2omRp/NcsvQ/v+rUhsJC7SsjqSh8f6agiWxfH2r92SIfOf03FIod9Qd0Ke
	 lmd86gxTxSMexa8/p/0N1ssXl+wdaV09t+EX0FsvE5cHjO4xv6peyrkiTIDrV9q90kq4h
	 rP+V7WFKG8ow7yDUJPLFfQ2zR9cnwnbQpKW2Vq/tzJ/b/8XA1SGgorDjChLqZIfwwi0yR
	 wzFg3XACoV2f2G5pjPWL2rA2nGuMPqipK+vufUCWc2Zk2w6CpxVu7G4p6eQjWOdrDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlqaOcS;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8318B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8318B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlqaOcS
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1182392a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883491; x=1797488291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=bBlqaOcSZWLFRdPks8CdN73YlJmKzUXUxfVk95Uk3+jTxx0Lh7fDibkFVJZzpRL9iZ
         +4GsKjP64OFhM48QwmPOslgMtA5kW15rIcqbVjSP+VozFAnSKahFl7fXweroGyigI2RS
         zBl0TuLa70EayCtWBkfut27vlrLjtfHAt9zYpGmsjndxg1nvT+0YDBi6iMTipAL2OmE7
         ujIbBEBsV+9YodQ7TjcmlG2tsStFFa6ZEqJuTGV4fV7hb7o340A9NHalzH+5l8OXX1nX
         YBW+Mb167jIuoD+7fExdMuES0kkhjD0dDwVEOAm9cSzfga+nLMg3ytrHpROF74jzqe7n
         FjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883491; x=1797488291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=xorIPtdRuY97FbVdcTdS3uzgqACR3KvFCELwZ1IKOx4ltcGsMeGqcHiXFHxOjjNn/Q
         cTIVvJxMUqu6wEMq2KsMLwvW0aCETziAywGwXF3GFyTx/swjN9U+NWloRZK0G50aL+gx
         tu7zLDFN5C6ktIyRep2aXuF9Y4ytw0NZGpiv/jBFR8f0T8GlXf4cKoFCQ8ODTmYWQltZ
         NNPkuD4/uzEutZE7G9aeY2wQY3mKZw96f1s5Wuy7JFaYi3q82Z5tOUTYSVzz/WNCK7dR
         ftEJyqAvD3PmEuXZ012VIvysvYvuP1QOiThPy2SlwjUvfyWKyrx4VgOczWF+liSHSsto
         k0uw==
X-Forwarded-Encrypted: i=1; AL+hErEVxnwwpoWVhm6wCPzTE7UTQVmTdbyIAlY+w5OW9YAvH5xPHzdok1OsvsuEhSYSbgduBr9Eq4FzA7spEnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlW74G7e5kvl7xJd5nf3yalphDTK8zhoBTa6e/YKLC+4qiHw4h
	rBmghUCMhLzZky6+BkiB9vzzQZU+kNUuG1DfmYX6n8wX2Xl58oqlM9E0
X-Gm-Gg: AZFdTZcv0tx914aEnKvFa+mXi7u7A7gGr3fF4lq+7UCwrR/InfEyP8KtEZHwMqyoqam
	vbA+EoyL5F50TjAh5vGNGtZdTS/D5fgFxvprnOao7VruJvILZb9doe0dSq9qMyLvyuxkim3imCA
	Ba7//pf9IugfP1JDzF72q/nPyu+vyAKejLC/Fkq3Yz8Nt4KPJz6VLl2Lsa/DX7MEJAik2sgJCCs
	GO5sEKqEJoqJxsnXqnt3vZIxc84P+1HFCTudB8di+9FTv4h7uhNLzBVxmgeam3Xey0WeYjVQ9wz
	5qYA4u8m1nMt0ihIpU6ZGvNxboa0FTKNNl2Yceq5Psl9NqdmjheJB60qMMI4vJ/cqHoQ/XMBEVi
	/rCfMQSWlS7u77awReoBWNCHyCdKs8YacGKZC8Ddkb2aTRBtMaMgV5+zRtiyk7PYK2qsioTQGY3
	CjcVWcnMaxrKxkLrc4eJ4fiT3XEVcpxzGjIxznYUXD7cH8lOJjY0bs6XsD6dYxNSwUPovSEe9iZ
	Ylsi2VOmYzLJLj5SePd10QXGYBiLWATfQDswXl1FTgZn/TyyBLGP7lOcbgXGEGTtETDcZSlPfHi
	mwQCsX1W5PZ7Mn4LzCzk5o9H21f3GBdUZxtCfle/hsKtRIyQRzXtnoLQIv+CgeWnCf1hMuy2X1w
	j6u3Asl7uyg==
X-Received: by 2002:a17:90b:1d45:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b86f5106fdmr5007145a91.36.1796883490766;
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm2370317a91.0.2026.12.09.22.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Message-ID: <5e397f7a-5434-4df0-8a90-be34d40d00cb@gmail.com>
Date: Thu, 10 Dec 2026 14:18:06 +0800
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
Subject: Re: [PATCH 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> I have the platform, I currently use it for my developpements and
> therefore I care about the clock controller driver and the SPI
> controller driver not being constantly broken. I would like to step up
> to help the Nuvoton team (not visible in the diff since they created
> an MA35D1 catch-all entry) in the maintaince of this driver.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   MAINTAINERS | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..cfceb0a635dc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19982,6 +19982,13 @@ F:     drivers/nubus/
>   F:     include/linux/nubus.h
>   F:     include/uapi/linux/nubus.h
>
> +NUVOTON MA35D1 SPI CONTROLLER DRIVER
> +M:     Miquel Raynal <miquel.raynal@bootlin.com>
> +L:     linux-spi@vger.kernel.org
> +S:     Maintained
> +F:     Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
> +F:     drivers/spi/spi-ma35d1-qspi.c
> +
>   NUVOTON NCT6694 MFD DRIVER
>   M:     Ming Yu <tmyu0@nuvoton.com>
>   S:     Supported
>
> --
> 2.56.0
>

Hi Miquel,

Thanks for stepping up to help maintain the MA35D1 QSPI driver.
I'm glad to have your help with it.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang


