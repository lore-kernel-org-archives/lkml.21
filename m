Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190007;
	b=CQSLRQPgHAQvAEloOdmZscQOup60ywIq1erRbHf4vWvjs/qMdxVG+StCY+V2srtQ3Fzp
	 10biAK2VC5wkOFCieqxaKgDbG20s5IaQPjYJsYfk89ziOENNodVGnwG8Do0TMknQE7dSt
	 6zZlbePFumnYLeGkd9v1ThB1HmBfjYxoityJv9RwM+YC5/BN3mAqOepkw1VzmfVrAJzDM
	 2djKXp7WwkaKiEzefYNl4d3IDhCzvu2P4mGTCXcwe0qycOCv6JiW/tmiICVgVUiJERle9
	 SukmNnD8GQoqF5Wjx3NI3hrS2yz8DaBKwGmo5pljNTid650LED8zB6UGqZaH1GGjvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
	b=QnVALvNLWkhbuBy7QDP6jZbgfvGf5wu3QzHAqeTS0f3mDq9PKlTD6KwlvMfq5oOENSVD
	 pPpLPvSMtKuKBX4FTV3YSmSWJ4qwo24CyKY51vi2H3KzCBbm/zF38MLtQqEKuGXurVe+y
	 JO6o8mjmKzp3WAejTNFUbh33BbbDnHR/7q+e2yH6ySImtXlWnletti27TSjFTWL933Cpo
	 4s33kPBo2PvoA15tXs+p5kc5Z1gSEwu2ENw5YLaQqQcRagD1qaCQnrDEHY4VErL4GJrb/
	 CH7hlX4LyiUo3Gr9CRv8bXrU6xMfefD1G0e0qEa0GLsKjcFGSI7g8QvaOBjOBqmxHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLigxP9q;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB111606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLigxP9q
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-14394530ec6so8403962c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796190006; x=1796794806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
        b=cLigxP9qI+f31HHOpW4yxP6wcdexn/4XwtY5qOBSH/XuRTpbur+6UVXJgcCa/oJ3tz
         BbzOqyDTf1Cs1t/K33wgwJ6hcBEO17Uq8A5JwjqfNAgqX/+2bg3U8SKDFWJ70qrFAviy
         aUKZywzPxrP1EV0ZXyl2aPHAhEQYQWHgUcB3KsUXPnPaUGdMYhJ/Jdx9vk5iUYpc2fBn
         hKza8IxwIxcQNEk4zIDkZUaLsnYGc8lzQM+k1gHMEkvsPbt2onNRMV0Q38ZODwPP3D8M
         23E+MPFI4d6Jh4+y9nuCxFCBubAUWvzr28HABeJVi03kZvhvAqdtigGDjvcEl4Q0jfcN
         85Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190006; x=1796794806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
        b=CJDjSYPecVPFw67Of+axn5tgGneAafncA2QdBquYZDQt4FUlEsXtPHJx1lu5pBVHs1
         TSX8rp0PPMEe+Kjm3IRRooXMgc0zgGXEtyrzfsFWynJVOXCLL4CXxMjjveTAagdLppb3
         EijQsDd2Nggr3o7Ilo4li7+zHdi/3KWn9ak6lhMaitYOeLdBQoNRCZTyRwzO1EwpDqI2
         uHhqyR96swpln7eN+EThd00i39osRGj0nU6ll1w+LIoDm/hTO+pz3Ps4puV3nKFCHeAG
         KNiCKfg6mn3PzJnGglzDjaqHFs7eBade+lsCkcvIv5J/Zuz5R5/58tUoNrWqGbWwIt7v
         Wn+g==
X-Forwarded-Encrypted: i=1; AL+hErGHAHJni70vnj7gkZg5/Ph+nlPCL5u3STEbYfPfhwSFgJe6sZHDnX6httAUpakTgUvSO/Uh1P65tDDqNT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i9NWw+jmLwAnXr0VO9FOgUQeM2VwIOMegK3WU48lLkDltUH5O
	L4ubnLyVeHYK0NQjCjkpw/PP0BjCpg2YesezeatJyFA8MTSqSd3+LDym
X-Gm-Gg: AZFdTZdYdB5QRzyI+O1Xi8GcUqD173FbcoGXpvNFbuTRFzf66f6dMTZ0WsBdEKEIfYj
	gIUANuHftfge4uLYabsqPzopAGWWc4L8KE91u141XBLXr8MH+LABFfPlf0Eutkx8FodPZdb21L4
	ltt3onHZ1eTQZG830W26vh4u+K6+W/qiyzS+v4EBc2Ne9R+/lBQgVsHR1rS8LOidSDfzTaIjK00
	L+E5qBSBBY9b6i4c5HfhY2XwqfqM/3a5OAas3V4cTGdgXLTOvN4Tnf2WiIr6q6GBG2OyJIgzkRu
	zJ6bDMdWxmOfmlLsbeV742x3pJROt6nytJ5qesqCOAwISbch6f9qu1Uhqb7acYDbVYsj+6l8Ybo
	sYgDaVb0tKy5vWWIgi+Pdc0mrb3D+FLn+71WgwLz2vPT3nKFP7JTgYxMbzcKuRitGRSJVc85PIM
	/mV/bSDMURFpTDDjgSWuN8Sq4SPDoVGi13Qbqa7ilkQ2wSIIXd0now6ktSRgO+OEB1ynXkICgQZ
	ePpx08i8Alu2BmrqC0o7HLRAWMAhSq23rtblcVbc6aIC6T8S9g5bfaxh4NtFal6H9x7AFtBC79p
	yG9T0kVfhM/O9DWlc0D0HRQA51bo3i5hK5PhNBAH+pg46faiUA==
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr36847692c88.5.1796190005605;
        Tue, 01 Dec 2026 21:40:05 -0800 (PST)
Received: from localhost ([2408:8210:2436:950:d967:5f76:cd5a:951d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm111719964c88.5.2026.12.01.21.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:40:05 -0800 (PST)
Date: Wed, 2 Dec 2026 13:40:00 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] platform/x86: bitland-mifs-wmi: Add a quirk to
 hide extra controls
Message-ID: <aw-usStS7hBv8Hub@qby-laptop>
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
 <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>

On 26/12/01 08:03PM, Bozhen Peng wrote:
> The WUJIE15 PRO HPT does not support the GPU mode, keyboard RGB mode
> or fan-boost controls. Add a quirk to hide their sysfs attributes.
> Existing models keep the same attributes and permissions.
> 
> No functional change intended.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 43f709714edac3d731378349f9fb5cbf6b1fc09b..9fa77e667a1a8ec7e152555fd47a56711e484095 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -108,6 +108,7 @@ struct bitland_mifs_quirks {
>  	int (*check_performance_capability)(void);
>  	const struct bitland_hwmon_config *hwmon;
>  
> +	bool disable_extra_controls;

I'd suggest adding bitflags like the uniwill driver.
Then we can control what sysfs attrs to enable with the bitflag.

>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
>  };
