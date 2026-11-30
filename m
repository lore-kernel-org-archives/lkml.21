Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070163;
	b=TOmjyq8oj6kdd3voO+ZST88xfpPGXPDz1L1/OBQHhCHXBxW93znCvWfO7eRS5oVywlJL
	 ZRWH4WXlrXJNsVkRVdnJzJsCwCbZayTLNpQOWxfMtWzujVG7R9O7m1dPXwCp/g1W502Nt
	 o2Xz3NVoDFU4vRtR9Xrpvoa1brQwlTJtRwtWG5J6RQitFyDxzQKRg3RpF5jl7IRf5E6yL
	 hYVUtjfu1jtCuPvK8E/GWQEYNYjvhiEOYjNUxh3X/oaaJpQCVu/VQug24TiWCVH7cVC42
	 RIxB/717fjEIIpW6A7n+4cv/jZIn+ID6UqJ5m+VMFMOoDNrGNd/WUIu2n+HkA1xGObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070163;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=zFIQCNT+HwBJA9n24wEldQK5QmzlQpjECLq4xzLpGdY=;
	b=u3jOFbRxdzPSyljk3R0tZjpYzM/nsSM+sU1D8JRYVeHPJRAWlXqBSQg0hDzYxy0HGa3w
	 qc9E1dndbbUCIajAaCq8Hz3s9c/zGLI2ntcpYiRrKURLdOK8zOi2MFdbhMxNmDMe5YeFh
	 YVXAviCXfKL5WFGaoJpN4ZDFBfRkniR/+RyXTSdgUJOg5Wy3wc9s4augCQH3VOv3hjoyD
	 enad+rIDH6f60/7lKtP7/wx0rOEDRgywriAF6dFBWGQAqaghjtYvx23zIhVPbwIBBalGK
	 BHA+pRVCrBX85ggp1NB60C7GXjnMKdDxXw7LAlbN7KXjdQTB1aoiHNLNRnImZGGtwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rNziFPFi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBD7606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBD7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rNziFPFi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1E651C2AC72;
	Mon, 30 Nov 2026 20:22:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AEAE96007C;
	Mon, 30 Nov 2026 20:22:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0EF2C11EA05DD;
	Mon, 30 Nov 2026 21:22:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796070154; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zFIQCNT+HwBJA9n24wEldQK5QmzlQpjECLq4xzLpGdY=;
	b=rNziFPFiHwkoPZ/Q7dXhI9A+dB7q4pg7nqN0qIplkL5NOqxUraB4Z08tN86FhBmBahshzh
	kt12ZG/302Vos0GIsrX9RhIORRBnY7MSsqwGbBM29zFce78DDRYAMjQImfAcAgZSYlk64I
	VxvOEGHOJ99wKBR+it0IMlTt1RcFsLJh97BM8iGAf1p5ajypYbCyT1X9QDck4vR0RWdj/G
	6zHS7cyv3DfQPh0mADYJPV/AaYxwO+LCRgEEfTKMuTwxWKYcKEjhA/QWNYSADBtrx6kIzb
	k0LTPf2eFFBjbQ4LTnn8vMTo4fqtmDco/FRNYtLnEeMkP+38jDXBvKsuQaAGCg==
Date: Mon, 30 Nov 2026 21:22:32 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Cassio Neri <cassio.neri@gmail.com>, linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] rtc: lib: Implement rtc_time64_to_tm() in terms
 of time64_to_tm()
Message-ID: <20261130202232ce193cec@mail.local>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
 <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3

On 30/11/2026 15:20:49+0100, Thomas Weiﬂschuh (Schneider Electric) wrote:
> The core timekeeping code already provides a function to convert seconds
> since the epoch to a 'struct tm'. This can be reused for a the
> 'struct rtc_time' conversion.
> 
> time64_to_tm() can handle a larger range of dates. It is also
> 20% slower, but this function is not a hot-path anyways.
> On the other hand this saves ~600 bytes of .text.
> 

While not in the hot path, this is actually time sensitive which is why
I always hesitated doing this change. I guess I'll apply both RTC
patches in my tree.

> Signed-off-by: Thomas Weiﬂschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
> Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
> ---
>  drivers/rtc/lib.c | 117 +++++++-----------------------------------------------
>  1 file changed, 15 insertions(+), 102 deletions(-)
> 
> diff --git a/drivers/rtc/lib.c b/drivers/rtc/lib.c
> index f7051592a6e3..ce7dec160bd9 100644
> --- a/drivers/rtc/lib.c
> +++ b/drivers/rtc/lib.c
> @@ -46,110 +46,23 @@ EXPORT_SYMBOL(rtc_year_days);
>   * rtc_time64_to_tm - converts time64_t to rtc_time.
>   *
>   * @time:	The number of seconds since 01-01-1970 00:00:00.
> - *		Works for values since at least 1900
> - * @tm:		Pointer to the struct rtc_time.
> + * @rtc_tm:	Pointer to the struct rtc_time.
>   */
> -void rtc_time64_to_tm(time64_t time, struct rtc_time *tm)
> +void rtc_time64_to_tm(time64_t time, struct rtc_time *rtc_tm)
>  {
> -	int secs;
> -
> -	u64 u64tmp;
> -	u32 u32tmp, udays, century, day_of_century, year_of_century, year,
> -		day_of_year, month, day;
> -	bool is_Jan_or_Feb, is_leap_year;
> -
> -	/*
> -	 * The time represented by `time` is given in seconds since 1970-01-01
> -	 * (UTC). As the division done below might misbehave for negative
> -	 * values, we convert it to seconds since 0000-03-01 and then assume it
> -	 * will be non-negative.
> -	 * Below we do 4 * udays + 3 which should fit into a 32 bit unsigned
> -	 * variable. So the latest date this algorithm works for is 1073741823
> -	 * days after 0000-03-01 which is in the year 2939805.
> -	 */
> -	time += (u64)719468 * 86400;
> -
> -	udays = div_s64_rem(time, 86400, &secs);
> -
> -	/*
> -	 * day of the week, 0000-03-01 was a Wednesday (in the proleptic
> -	 * Gregorian calendar)
> -	 */
> -	tm->tm_wday = (udays + 3) % 7;
> -
> -	/*
> -	 * The following algorithm is, basically, Figure 12 of Neri
> -	 * and Schneider [1]. In a few words: it works on the computational
> -	 * (fictitious) calendar where the year starts in March, month = 2
> -	 * (*), and finishes in February, month = 13. This calendar is
> -	 * mathematically convenient because the day of the year does not
> -	 * depend on whether the year is leap or not. For instance:
> -	 *
> -	 * March 1st		0-th day of the year;
> -	 * ...
> -	 * April 1st		31-st day of the year;
> -	 * ...
> -	 * January 1st		306-th day of the year; (Important!)
> -	 * ...
> -	 * February 28th	364-th day of the year;
> -	 * February 29th	365-th day of the year (if it exists).
> -	 *
> -	 * After having worked out the date in the computational calendar
> -	 * (using just arithmetics) it's easy to convert it to the
> -	 * corresponding date in the Gregorian calendar.
> -	 *
> -	 * [1] Neri C, Schneider L. Euclidean affine functions and their
> -	 *     application to calendar algorithms. Softw Pract Exper.
> -	 *     2023;53(4):937-970. doi: 10.1002/spe.3172
> -	 *     https://doi.org/10.1002/spe.3172
> -	 *
> -	 * (*) The numbering of months follows rtc_time more closely and
> -	 * thus, is slightly different from [1].
> -	 */
> -
> -	u32tmp		= 4 * udays + 3;
> -	century		= u32tmp / 146097;
> -	day_of_century	= u32tmp % 146097 / 4;
> -
> -	u32tmp		= 4 * day_of_century + 3;
> -	u64tmp		= 2939745ULL * u32tmp;
> -	year_of_century	= upper_32_bits(u64tmp);
> -	day_of_year	= lower_32_bits(u64tmp) / 2939745 / 4;
> -
> -	year		= 100 * century + year_of_century;
> -	is_leap_year	= year_of_century != 0 ?
> -		year_of_century % 4 == 0 : century % 4 == 0;
> -
> -	u32tmp		= 2141 * day_of_year + 132377;
> -	month		= u32tmp >> 16;
> -	day		= ((u16) u32tmp) / 2141;
> -
> -	/*
> -	 * Recall that January 01 is the 306-th day of the year in the
> -	 * computational (not Gregorian) calendar.
> -	 */
> -	is_Jan_or_Feb	= day_of_year >= 306;
> -
> -	/* Converts to the Gregorian calendar. */
> -	year		= year + is_Jan_or_Feb;
> -	month		= is_Jan_or_Feb ? month - 12 : month;
> -	day		= day + 1;
> -
> -	day_of_year	= is_Jan_or_Feb ?
> -		day_of_year - 306 : day_of_year + 31 + 28 + is_leap_year;
> -
> -	/* Converts to rtc_time's format. */
> -	tm->tm_year	= (int) (year - 1900);
> -	tm->tm_mon	= (int) month;
> -	tm->tm_mday	= (int) day;
> -	tm->tm_yday	= (int) day_of_year + 1;
> -
> -	tm->tm_hour = secs / 3600;
> -	secs -= tm->tm_hour * 3600;
> -	tm->tm_min = secs / 60;
> -	tm->tm_sec = secs - tm->tm_min * 60;
> -
> -	tm->tm_isdst = 0;
> +	struct tm tm;
> +
> +	time64_to_tm(time, 0, &tm);
> +
> +	rtc_tm->tm_wday		= tm.tm_wday;
> +	rtc_tm->tm_year		= tm.tm_year;
> +	rtc_tm->tm_mon		= tm.tm_mon;
> +	rtc_tm->tm_mday		= tm.tm_mday;
> +	rtc_tm->tm_yday		= tm.tm_yday + 1;
> +	rtc_tm->tm_hour		= tm.tm_hour;
> +	rtc_tm->tm_min		= tm.tm_min;
> +	rtc_tm->tm_sec		= tm.tm_sec;
> +	rtc_tm->tm_isdst	= 0;
>  }
>  EXPORT_SYMBOL(rtc_time64_to_tm);
>  
> 
> -- 
> 2.56.1
> 

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
