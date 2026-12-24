Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087440;
	b=CYRvnWzun/fEplXZoXoZF4bXjU0SiJAP82rXxWsxAEv3He1lnKA5QovE6jl6JlSRrJ3Y
	 6V5Ul52RD7ES4fLUJd3XmPoqlDAwhabj71J4knMraFcajTZIAjmil6oobrJGNT4a5BzMP
	 pbY+INji5ydcUbyJIlg8zFAaZu3ronjvvjaxjClFhtpFoYrf4bQEEe0cHjdwS+jl50fGi
	 oFVn8ynJy3zvOmoxCQOKjS+ZPpYLJEkCT9FlECQ6VPxH7DcjqgSAo+JZDWV5KnlqVyNCL
	 9cLJ1fuhN2M3ffQA3sz8BQ8pKeTmIR5bmq6hQN2YZETaqdG1BBX4g9jl4jasGPUvwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
	b=r7smnugyEuBuuG3vp6nSUyv+E3PpF3PU/ppgPPh0t8Lfcbe/BljRePTYIDaPTZtCYH2M
	 7V51LKYr5zvs9euGIfaZjveOl41iWhVSWvlEdXd411m0raE45cXQ6LyMZm0hqIxQBccKo
	 ouO+0S4gA45OtzNADWMyL7jn3AFQPuRGiI6FhJ+gG/XciJDNMUMKbguulL0C//sxEDZ3E
	 Dp9K0truZA59JfmbnvSyI591JRKbLAEApvgpqDJlWz6lcRzNCwoS1kfZ7/aLdvrzSp5jb
	 yEEYyNBQ/i9L5dpNKfdTWa8wWuD78wFxA66R6R1yMC4/1t79qErPwxzqANXL4oyrSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEs5hibw;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB4F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEs5hibw
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so3938652eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087439; x=1798692239; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
        b=iEs5hibwBoemz8/3/GgYNLxiCq7mhWcY0aKLMplYzmuWlkFAB3VD/jUE58TOW2FxJY
         ouKXngo2351+n0wCVvae4UsdLPeBMtS9MLbDqc2z5JnvyNOlgfDCSYdfL4ehp46VVFPr
         GMoDq7C+hRDcKN25STbiWzzDltYPzIfATUieXDuhkSYyT3mZMGilhh7u7bMwH9IBADEC
         awuGnWdOs+E3xy/u7U4xgmhngHLFBGSRxJD2Z2SxeX2kVFsnapMmQqwMYsDB++wiXK9Y
         pgToPQVYvy9g7PpaifzgXOzIaCi2LCPoNI84zfhWnsjx2IWKobQ3K8fGXFLB0EeOgcZ+
         wdHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087439; x=1798692239;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
        b=XqJvYaIMZ6eLk1AMVjCs0meTDPdCBeruf+wd94uImffB2j9BmhzVNmWjmDNysfWtjU
         gGqtN3XSdjNdcodEfBaLv7poHF6Cax0evMzESeej9WRPEoJGBo1L+8vjdCzoEBwjHn5x
         NvnL0RqHDmaq9EJrqt14XwZRDtdVAd6XY5XQiXJIkGeArmkGXnUs99COkBsBBwkzcbX8
         didI75FXLIroSKNp79u19YvKLLOnRpQI0iMzEOf0f33q5nS/mw0barz9GCcIIdJBb/ee
         5Cz9BIgqB71UpBSpEq/3K9hA38MdBAw/K0VKJVWePWRITbPIOs9C3UfPa47b4Pw9f4iC
         5X4A==
X-Forwarded-Encrypted: i=1; AL+hErEvWE+e1JGE4FKBsOh+P4c5+GmkYSmLh5qgeWiDCAVUDLVUtNXPMLOX0pk/emPm6T0AKYaRYuJb0jNdp3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+mcVb1iqtCE4mg1cNsVO7zsPjXSU+iU0FnXq8Tr0PRN2wuJbF
	auAv7PSS3yEL3HBk89+lh7cOhTjqv1IJ0FxMdFB9rYIPTlgkhYknsrAu
X-Gm-Gg: AZFdTZdImSWywu6b15Blnyux/bA+kksKEzshZopVSx6pRtVebKff3u7UVznuoSAvbTW
	ExQ6ZDPxdnXn4jD9ieeaKdNHfmr2nUxbh656mZlkrLcdryPnW5fGDocCsrLZSDqsF91QIYijRDe
	QlhgDj86BsHe/jGr3PRNIII2e1dBgGciNhMKqIBR2bd9gTTJVJon5UbWzyhnHZDh4H4xzMs8v/k
	pQALGg+4hlzrG6G4ws8I9uEctZLFFS8ptujGwqJdvmABWetbZnDoAwgfJFaNbdHOhGt1MgTdWxf
	Szv+KBK3cUruQQkoo3nOH8OBGZJ++gE16coIxMyw/T2zl1dNu/ThAvzoHFyeJpMs9o8VcuGd714
	TxYalv/O9P9jHV5ocJcPBEjBW0dK/7CITHF/EHuJGqVW0T1krw1fel49IzcscMiNe/M2o6J9saI
	kK26WsYbsOqxVgvsho5vj8rV69aJc+HUSm9DleVhHRDw59PME3UACjORKnwI77siP8LvW8TiTu9
	I85uTTsed8+3q8lI/oXV/EiBveB08lH4ULxXRNtvjaMu6YujDDykmwFZgLkGq3B4BJcXbHD0xNk
	KFTTUes5Xs8NJ9fQYRsAG4+hu3/AV4KLRJgXTIgqBdn/h0eAnZ3dMo/6w5jd7RboC64WOZK3RKQ
	x
X-Received: by 2002:a05:7300:114c:10b0:386:c6dd:261e with SMTP id 5a478bee46e88-38b278b94e6mr6838292eec.19.1798087439504;
        Wed, 23 Dec 2026 20:43:59 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm43070493eec.4.2026.12.23.20.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:43:58 -0800 (PST)
Date: Thu, 24 Dec 2026 13:43:56 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Victor Probio Lopes <victor.probio@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] ntfs: RW mount stalls for minutes in ntfs_empty_logfile()
 after Windows use (7.3.x)
Message-ID: <ayyjDEJJhjoPO9ki@hyunchul-PC02>
References: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>

Hi Victor,

I have sent the patch to eliminate read request while resetting $LogFile.
Could you check it?

https://lore.kernel.org/ntfs/20261224023438.2840822-1-hyc.lee@gmail.com/

-- 
Thanks,
Hyunchul
