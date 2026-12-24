Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798130534;
	b=xdewJ+pPGPXHFCJv9vOd1U5Yo296RZRpTVKiRNzVNRpyw79OApzwsUqtjTo/w7XexdMc
	 9H7R9K4CTLnPizjx/xxbIxRoPZSaA1nyhDyvIGzbKKqgpgd25X5xz6iAJ9vswDUmO9H1t
	 bU0so5m8ZqUfLqSNYnP8ly55wQ9AwZN2Dq5fNbnJb+zaM863EhiXtmzsRNedqHEj1eYNt
	 l8mOMBUHPCwTz47fb/iWP9Ad/gKurh/kri0qJHk+2EYq9rv/ruKg+oR7yFmDOaAtP/MZq
	 9c2YBSfW1bW8ysXRPe3dIFqWodlzPrwpMmG56ptya/z8557sKRAM7V8ruBqExyPezwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
	b=SxP/bHgD5sy3Pc57QgagGqxj7KXX1jx52VAlHbQA66xNJdOHWrj8CSHSH+VfqpUmmUK8
	 zFJ0w8PcKyDDUxGF8uZQA+ZTH3ufhXbph++3lFWbv/5uwCpiDuzeI/Tlw784QQu+WHGtP
	 3CzmVKgyHAVoPmALocG8UBnxRr4YIEvQt3gh1V+eqv0DCsIwmrbQKcpaFr1kWki4xVKlG
	 iaEuwkzG5+PtWkMudJmTVV/73dX6yhShS6XBIpVvfZAzCL/UlVojUhd1Q/6JcYCCO9wy+
	 2mAF1d8mzgAC5tQocF44VFyPc0QY4TVd3fkHUkfmV2jEFlyAntxqPcgwZbGSu4qoQxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhCC91oA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373F6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhCC91oA
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so4070759eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798130533; cv=none;
        d=google.com; s=arc-20260327;
        b=DfO15Te5RYscwTpgA/jgK3Suh1AbLnww/7nbiZE2HdfWX/LJm2/nKNCDZp+Hx2A2hN
         VFowmCssva0WJcATIJubdvFEDwQl1etMSyUI20fEFn7wNgcnLxhC+/Sjz5cXkpgQwKSm
         uFLQLMXTCQx1huvTrHy927NZ8YsvBVYDbYlawF8lhUwII8jDg2pYKVlK1ulw/nVD0oOX
         WH6r/NoQtjQpmEmeRmxxwPPf3kmQw6DmKC9Y7UayXi6CFF+8kV6zmzW84XXepi5/0aNX
         lRX+eG5feQtaBbridI9WeQKgBFYQHDWNE9nVbQ8mxwjkwmxa4RmdjtjrVP97Y5FOJhkp
         sMTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        fh=8Qgpjuzep152Xzybjcy+XTGTA4Pzq2X0+OxU6+tPI/M=;
        b=eSA56keiPbtikTXf9Ysmw3hZKZ2vi3cYeBfHYF+q+TlG7xTLvIktkAoRlEHXxuiwn3
         O3SsAA7LYhmeGuChyxJiGgLCGOu/HF1FO3xYE3kDu34fLnw7MhuAQ14UGvW9RaI4PR0h
         MOlV3VsjY+qKX/SjXtchQPkWInT231L4uq56FI+xsw1QTqtnTMsPKzR48Ps9fRC0kzng
         /Acg2qagcT2RN1GA6QotUFKARGsxz5H2l0gWFLO4wl+6IVB2PQg235j+WH6HXr2HdK2o
         wILdRIrEhUTfan5Vea32GrqzVYQ3Job6vip5putWs9HlSLDuJD/hOpuY0Cv6hsq3ClVO
         YE3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130533; x=1798735333; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        b=lhCC91oA5+kVX01BOURy+TTWYicgbixrA/ooYB0LiN1G6JGkm1EbV/yie/1RmcuUZS
         VRchH/b6xpm7jmsA5pHcRu16wLwbiErAZIlmX5USvEEAYDP//OU/CrgSdjCI+UF14Gex
         UA3Rx/nIxu8uNyJvhFtGLV9J+Id3SbYdlr9o5H0kn2rMVTWfh/Ssj4Wra/BZ9u1TCpyW
         J+Ys3Ys8+kU/yeeAAiFtsetSjw2PaR3AEktpQ/SsNTTs/DBsKtGxRRbOaM3JhsWiL3f2
         Ihnkq70H47p2EJQl6hllzCT77iNDZAqpsmgmgV/70bs+Sl9p994xgkg+LN95dUkXmwV+
         fb3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130533; x=1798735333;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        b=MbK1TUJv9YEO2xwoUgpzKJReVKSXDWC5pxLERHd/oMwC1xMZTO13pc1Ari1di4JOL/
         3jngulr1kNnabknJxVz+MoiJ7WaB42sPjq0UWrA/hOMNe5bWNFk3PEY3RXIZk7BMQAAk
         aVRBECz3FjhhfHhD332+jbbN+ZAuhPX3sqsqYXjhWBCAkOaLV0CvBsbcVeGxSTwifEFZ
         tkXF6IHVDEiktWvjLw3lKbD8RyL3y5TTHxEK+q/n75+NYgH8qClC91QVw6tbA2kT8CWw
         gFFrEmD0ZRpF9/3iausQZL8hgUgtaTjCaNIqWP+w8iscGbxsO40mZ4qqDagkEcKk2WJw
         0bNA==
X-Forwarded-Encrypted: i=1; AL+hErEaOTDi8dmE4fBk6qjpf0ctTKbpOm6yqj4dQZpCliXnckVocmFJql634xFqRQIGooQ2M0A+5sVB76230Go=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQbkAEtBdu7XJybhSl//l80TtJV08jPJi5AntUUeaw9DSL1McY
	q0pakEYhUDZp/RGyRAM2s6yQBligFoxNiDI+c4p6WIhA93qg8hOVDY2DaChZS6mJ6nPQHjGmnX0
	GG4jKQOSWbtuk/dVeygyin061bOUh7w8=
X-Gm-Gg: AZFdTZdJPjPGv4USCuUq5bLJ/AfIgXQym2Rvw7JOAPYItvIYzcB9qq0xgAPe7jMDNP3
	DLtxcoMySGz0SuJAxhj/vhW5l/Y8V7TLodFnIGIe3gWPZ78dMXLPQbta83f9QarG0N/WwAdKtcg
	kWGHY5nCmcKXiZS96mX21Y0N2HvuySR71LSv0+9nHPfEzVxAjgMtacQT+JsoFUDEWNhwQOLI5Nu
	hzbH+tDzlOv3K6WqIAWwk6/TM/VEUW5bnZboM5hmtA0KsSQXTmYDnxIZw8kS4NkH1MYroBwlUdh
	sZk2aDBXPdoEnI+BRKukMuxME3iL1Or32EDxhGDjEHWy2Jr90NDcjWEjLDIikdRON44FqtYExP6
	MzLNqdb1oZSHW7giMSXASJjM0Ux9LTwSBL+WyIfk/6Nd2q8u7EgFDRia74pygLsC01dAxNFK4t5
	CceHqhGZgplSK5L6+JK9Clj+oxQUCFYujX8pq3af0dOB1FcrUicvEPXXjfP/2+xkv9yp+aGEUq0
	NFP9bGE6MvGgdzVHwJneM0ABaB3nbG6XCdPjFTUiAtHyJsciTlBlvcm3dNJeDc1hBRT7Gw6
X-Received: by 2002:a05:693c:a794:20b0:385:3595:5e87 with SMTP id
 5a478bee46e88-38b182a9ed4mr8695101eec.16.1798130533046; Thu, 24 Dec 2026
 08:42:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>
 <ayyjDEJJhjoPO9ki@hyunchul-PC02>
In-Reply-To: <ayyjDEJJhjoPO9ki@hyunchul-PC02>
From: Victor Probio Lopes <victor.probio@gmail.com>
Date: Thu, 24 Dec 2026 13:41:37 -0300
X-Gm-Features: Aa3M54pPpXWSUh83AVJ7W9QXlLONP1yWy1FcUpqTJ8srYz5MvW3-_9mlsU153sE
Message-ID: <CAJMVJtSuhvZM_CQYP6RqPMYb7daKQdxfU3XZ8csWsjcX2FxF0A@mail.gmail.com>
Subject: Re: [BUG] ntfs: RW mount stalls for minutes in ntfs_empty_logfile()
 after Windows use (7.3.x)
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Hyunchul,

Thank you for the quick patch! I built it as a module, loaded it and
tested it under the same conditions, replacing the current NTFS module
in my system.

I am happy to report that it seems like everything is working as
expected now. After a Windows boot, trying to mount the NTFS drive
(without any workarounds) only takes 58.60 milliseconds:

> cd ~/ktest/linux-7.3.9
> sudo modprobe -r ntfs
> sudo insmod fs/ntfs/ntfs.ko
> time sudo mount -i -t ntfs -o rw,uid=1000,gid=1000,windows_names,nocase,noatime,umask=000 UUID=D634751B34750033 /mnt/data

> ________________________________________________________
> Executed in   58.60 millis    fish           external
>    usr time    6.16 millis  511.00 micros    5.65 millis
>    sys time    3.65 millis  150.00 micros    3.50 millis


> findmnt -no FSTYPE,OPTIONS /mnt/data

> ntfs rw,noatime,uid=1000,gid=1000,umask=00,iocharset=utf8,nocase,errors=continue,mft_zone_multiplier=1,windows_names,native_symlink=raw,symlink=wsl

I repeated the test above more than once and found no issues. Please
let me know if it requires further testing, and I'll do what I can.

Tested-by: Victor Probio Lopes <victor.probio@gmail.com>

Thank you again for your time. Happy Holidays!

Kind regards,
Victor Probio Lopes


On Thu, 24 Dec 2026 at 01:44, Hyunchul Lee <hyc.lee@gmail.com> wrote:
>
> Hi Victor,
>
> I have sent the patch to eliminate read request while resetting $LogFile.
> Could you check it?
>
> https://lore.kernel.org/ntfs/20261224023438.2840822-1-hyc.lee@gmail.com/
>
> --
> Thanks,
> Hyunchul
