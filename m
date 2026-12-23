Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035284;
	b=KnRLZNCA5M8AkXAllXDqgFtOgt6fGetuy5J9N2GNIB/g68AU6T4kdaZuWQfFmUxwqJdc
	 GMdZBSpQeqAlY/hh6QEa8J9FKYVYPp+73J2lxZmlsj8bWcOsXRTUuF0HfqPtcLQSe8Bq5
	 ot4T3ed97ZiGj0DzWaUpHzvqC6tdjheLAgmijBbZHS8rpCoc9tlk9ZnVHoKrj31jzN4f/
	 Ehj50Ro1g/U4jfg5sr6uy13dnYu+gHtKNuOnmxzvaPw0ZIkcynG/xdpStI8j7H/agFS3U
	 OK8k/MJHqWiDIrSZXGfhAixOq4qMhd/Mha2J0fc+z2v7ztxfFTHqlQrf+/KgOPU6alA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
	b=1QK0H/giThEu+PqP1CLZbu1MBPT76wZ4jO7S0wbNRvc3WT/K59biY/koi81R5xaZ1LA/
	 WEmjTOVVK7Io54y8vCbKIZbOjei9FkeCplm1gAFG1rvsqGsInIovkV/ERfwg9l77ODIdX
	 EwCHi8c6hT6bvbKYbzDT/d63Aeu0eFctrjJ5ZPkU1a/18ZDKTBwvTEZUe4Dfzv56ZsmvB
	 o7Hjmnzf0112KVt5bPElNvAtUDjcuQYDyF8SDVF2ZBxWtYJBR+1gSxKsqjiEa3oia4i9B
	 0wcd9Cq4xmKWdzh3H1IVZHz7qsA+IianRiJuUvlcRg8R6vLhailZaInyiuQV12xq1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GGoi0zIA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EAA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GGoi0zIA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so2998204eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1798035283; x=1798640083; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=GGoi0zIAkVPSP/WgK53Cqp4fQYbliuotULXy/Jh+5M77S0m3nhpQx6x74my8NZU0mo
         7fMGvdU6psL91J4szqN0lJk/XGz/3RfVibvJ9hxXmxv+9x5Pj+B58tLWOmIBjvf/WKW0
         Ooo4CvUfwgdiZTln8SBfPxlAr2qCX33YAnpFFKa2ccS0xszhZYhWwk00Jza9+GewG5Lh
         KOYldwOoGsfUCwSrpsGM28g9TfZBjjvbjjCPQJ8jSrC91UELrM/z1mLnqFRUwuIl0+ji
         I3IOl2SAcwwfWYvdPmpWXp8/sS+ORKA70d7NEIqZ/cwAtUqIrmaaNYtJpCuNYxcAyoCO
         m9Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035283; x=1798640083;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=PfUotzcJLR0qTVwsgk0zEcYXc+JVtyaDFidg/Se2VPRSfA1j/lqWfgKvpSSSJiDaKj
         Wj/GXekRmen+spJf0LQTNmo5zywyPEVs7PxRY7GcL6be3fG40a03JfeB7lcSURNRzYPl
         N6FtHjFtQrQwHbvejUpRdhVhKhbb5e1IUJ1udZKllASTTVwQifmVPqDkQIVYh2kgw4wL
         WT7RvGPawupDAsbM7M9Y7fIzDDV1oj9Gqc3kkIK6mqJKJDuU5PnHFzcFKAhG2i1Pvg6c
         sIrgenUs6vlH3yCBHAy8Y+GT3RhsbaSQzRT0YeOTwl7DN8k/8THDDxoYz8RSNV8C9mXX
         S/DQ==
X-Forwarded-Encrypted: i=1; AL+hErEfct0MjpM2nh4DBbepS/kGUo+a+tQA1wV5ixL+YtQsjUx97leQGW0w9BKcHE6HrYij5CbEZrfMjk6gwx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp3T31KKWTpEisABADF/5Eq7x8v3HsjPUB1T2TEiVBCZmygxuA
	n5PA+oW6LXvCqmVDzfgWnmjWTyhpZwAQvAwUedCQeK18jAwUtC0gHOXPXvv1Mo/xaTc=
X-Gm-Gg: AZFdTZdXq3DUZn2r1fHy3TRDrgQSYAv0oyVKn9n2mA4cz02ee4aXl8MLE+WulnmVYGy
	N95QphTXNzgOSP1Rdw82iPHEMTbfs11m/SWq1a8fhS1cn87X4sAH/xYvUP0DDLEGtLBTEyNQGjC
	BoX21JOVF2i+bv7K3cMapwiBZuya/x251Fh1LwbMvLD9MkGAFI+xAx1kjGzKw4wn9K6U+0AcmVo
	ODaKnSNwpOKA4O+vnrjur9DwyEsgwT2MeX8EFLpCmZTMAeWbTW400ghtOP7gSyeICm5JbhWbCFz
	jHN75gYAPFCUCFQSrCOa4fcM0YZhOLalqmEjUim/DhGox+gWeRqwcSriuNe+5AaidxY2nvXkcsD
	MENk4KUidVBtcfDAnSfhC9C52RzHaNJafch9nUDHgXN+w4Ls8ol8FNvWP94IZY1B70vKcaAn3nG
	azY06mPaO4yJOceS2G5+e31X2OalcW67EGsbvYknxXUJgGSueyy19fvFSKUGkOTcr105n0dKOzP
	rfQQaMDfiaDI9UXyWq3Jo0BYQjwu8R2FACYlhaG/oT+wIMrfYXfn3JWkPAXbIm45OLLaElTPWxo
	oFNvz9ulOhwt2tnFQh6PCEp0WrT9MDoGeKWiVTy2gh538qLRYSq/Gs+DJzoZNviS8tZMH0j0hTd
	A67dv1uiq9rATVQ==
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38b278fefc4mr8605480eec.26.1798035282994;
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm42425351eec.27.2026.12.23.06.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Date: Thu, 24 Dec 2026 01:14:38 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Muna Sinada <quic_msinada@quicinc.com>, Sven Eckelmann <sven@narfation.org>, 
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>, Shashidhar Lakkavalli <slakkavalli@datto.com>, 
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, Ramya Gnanasekar <quic_rgnanase@quicinc.com>, 
	Kalle Valo <kvalo@kernel.org>, Dinesh Karthikeyan <quic_dinek@quicinc.com>, 
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>, Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>, 
	Jouni Malinen <quic_jouni@quicinc.com>, Venkateswara Naralasetty <quic_vnaralas@quicinc.com>, 
	Roopni Devanathan <quic_rdevanat@quicinc.com>, Sidhanta Sahu <quic_sidhanta@quicinc.com>, 
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Goran Sustek <gsustek@gmail.com>, 
	John Crispin <john@phrozen.org>
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT
 statistics fixes
Message-ID: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de>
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
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>

Hi Julius,

I can't speak for Jeff (or Johannes) but:

On Wed, Dec 23, 2026 at 01:26:50PM +0100, Julius Bairaktaris wrote:
> Resent without changes. The first cover letter had the Message-ID of
> another series, and patchwork split this one into single patches. Please
> ignore the first posting.

You currently have 264 pending patches on patchwork, and 150 > have been
sent in the last ~2 days. Not only that, but it's the end of the year
when people are taking time off and review time (which is already
precious) is even scarcer. I would suggest slowing down, nobody can
review at the rate you are posting and you are spamming the list
daily at this point.

lachlan
