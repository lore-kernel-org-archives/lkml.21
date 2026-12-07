Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667103;
	b=ZKjJpQabcCw+czRsAHsC8s8Y3EI5pA7wLVJ56fADxu+4sSz3gJbPmUXROkgLznalAaeR
	 h+4qFtXhZvkmGC+5utOudR4sxzR7k7mzjCIZ8fEes2g1stA8x/23erJsOcIFWddAlEVms
	 gvGipMuSHUqa8w2gAlKBh+bu4mZlhL2oGnHi9dz3fUEj4YgoUl49qwqIQY/LQrqcsFWkX
	 KDKKJXYywz6sZsrtSSUFL2q3A2YSGXgz6Dpb/s1AvUl5IXHbOW12dPpnPT0vLj+nqW5yb
	 HiZ9tHxP6VXa1HXlchKjSMOb0QadZPEfgRvGeT0TI/BUCj1JJKL1b1kDEBB6Udx0PxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
	b=U3FBKD0lJgC4loRmy1szj81KErE0K8iOBqVrMjZ5573FWpBsKz63OjKFQQkaflQ4Lkbv
	 ay2WIUMyvUKvKnENh8LtKgGjvZn7Xdu0VQm0LDxG5mNfR7mISYMxSbr1eHgL/XNPjiohz
	 +pN8t22x8a0WOsAfSfxghYtWvV1Thhf8960A3SYVCrRMDByqjbkZr5WWfGB9LSHVH6YfU
	 1RbMCZAVGeYMsRPQFtQmMebrftKsZO2kPTDYDzQ/WmriWA3J5GtZ3n+MzKIYbwOd0UlVx
	 Ody6X8YU/IU4nlFp0EYWYXE98Ol76c61vVD2zX2DAHhDMhY1grZz4yTquvyK0i/4avA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDDC606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDDC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb606491faso22031635e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796667100; x=1797271900; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=Q0sby5vQzcrAt2RR2YioBXC8cYmMinHsg/Ipx28kvEUZwprUCZxpzrtItgmDGcLxiR
         DRbzUiqjBYdGz0CIMfhZEt/e6d1bDVsoKb12p0kekmBfpEuaI3Kx1NBFExIpyqHum1I7
         G+VCQhNKOooZsvFhqwFFsjeV6ymyT1FURrDCg2W9LNy1xCabht2zS72uAVTfrFJrryV/
         /xBlfyL5WlJkPGMbjO1HJeU1G4VMCrsTLaXzvxpntaoFFW71AZ3UKrJgtAGEhwYwJ/Ot
         e2gA1wj8oNEnAvN9qNP0evO4OthwvtjL/x1ApqnK48MwwZuLuIzUHVTbt/l8oaelK5/G
         XzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667100; x=1797271900;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=0ycxwEyQbFIU5ZJxE4Y6Tj/JT6zkgslhM2Xs9R4LOIjXUkw9IRH4+ERddfBXznv2w3
         qWsi2X3eLTS/wR9GjhNXBPobF1uScEUxs9wYv7WpJ4pyhalkVohEiJJb2tSWQKFEpqww
         ilqOY6w2uAo9YobjZF5pWNhP+MkMO9e4nit1nHp4TQ7NcsNt2M5Toyu5VVv5eRYY+LSX
         sIhwiwuzE5nUyPx9iLa/dkei2+TkqXriUMswFEUVvwuJU/g6o/IzVBVCj4Hf3ljOPxFq
         7RmIHWslKgU7UJ5VCQalwf31zfq9Oft5UApac6FVP8KiOx0dw6cVI+1YgVqadpogv/ak
         Z1pw==
X-Forwarded-Encrypted: i=1; AL+hErF7GpYwUFLd2Ldos+xQyFdYbiQ53Ukqr2d0WX4m+OWKALgqufxIWhQFluGcUjEgzFUxxsX+vgByLPgKy20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SLbtea9KFHQ7dha94wyH9Zf9bOsZJ2mXNa/TCY/nMmcbTz1wf
	2nQzizg1g2WtjtWTRSYKWNo8zM3DYByBpxLVMI+OrNtsUpd+f1FbuQZJjgsOlYxqUiY=
X-Gm-Gg: AZFdTZdDayGB4TXsVGW7t3kSPaGgEPzKtHu3vlL+y29//S+nx182wxeDiO5C/JoyYOv
	fl0QpXczdcqodE8tT/CEoK8UKBnCP1NRH3w52s/nxicRa3JBJrovKFZcBi4UlW1wXCnLehaavy6
	MwKTzN9UVPL5IG+X9F9INQrin26G1zc1OtL1NeZ6ucjpB+Xw5Ug2/++rJV38twoIdefuGIAM/rp
	gJz77ZfvrWvqxpg0cxUBuKW8e3NyziM++2QdmhzXQZ26xC/QgKUitlDYKkk6BVayfNz+LboCjZe
	8CK6Xe5z8xFZU4bAByi36i0Fa0i4YJ04t2PUIpf2/vwwvf7Aek/9ljlVmtn0UGLa3NQOmAsPNq8
	YG/BMlf6UfVq4c/riWn1SWu6Kvt4m4yOBshaoNLu8/VHoEdYZnssPejAXfepqAT8jSLhjL261L4
	WR1mZP+5CnSaYtdRvfxXXbdztk3V/tZwdU4P17onBP1pAqp0b5livqV65GUzKuzkDSX8eSITR3u
	swsWmQF7WQw8aSU+gq17eU1qnQ5OqZ437/6aD5IxEfJFzKqcIcAFcS6xw9dofyth4VaviN+vYdv
	Vw/zIiK5TOR4a+MPx2oA6oHqDJE3V+YifOejRBARon/NFtdfBldwKhPjZE3MIrT+4ztnSFNWCpP
	US646bjtQOSIZRfmkIUVrsMByhxUuA6PydhITcIHRVS2UmbIxGuQBZ6XjCkkWvrAU5Nm0nTe9Iu
	RyFs9SHgLqkeGJy7G0GTy+zpK6kA==
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr259407765e9.2.1796667100530;
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm8921675e9.12.2026.12.07.10.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 18:11:39 +0000
Message-Id: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> While a passive trip of a CPU zone is crossed, the falling comparator
> is parked and the thermal core only samples the zone at its passive
> polling period and when the zone reaches high. Because cluster
> temperatures swing by 15 K or more within 15 ms (heating under load or
> hardware-throttling at the hot trip), the core's two-sample trend lags
> the zone and step_wise lets the big cluster run into the hot trip,
> where the hardware throttles it.
>
> Add .get_trend() to report rising at or above the trip and dropping
> below it, caching the last .get_temp() reading under tz->lock.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell, measured without
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
> never arms the falling comparator with the trips used here, so it does
> not change these runs. Columns are TMU interrupts, peak temperature of
> the big cluster zone and the throughput of a busy loop on the two
> Cortex-X1 cores in million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  85-232 101-102 =C2=B0C 0.87-1.10  28 82-83 =C2=B0C 0.50-0.51
>   after   4-6    98-100 =C2=B0C  1.03-1.06  28 83-85 =C2=B0C 0.46-0.49
>
> All eight cores loaded for 60 s under step_wise:
>
>   before  3700-4450 104-105 =C2=B0C 0.64-0.66
>   after   9-95      100-101 =C2=B0C 0.72-0.77

So, the advantage of adding this implementation of ->get_trend() is
the lower temperatures, lesser number of irqs while maintaining the
same or better throughput (except for power_allocator case),
right?
This should be added to commit description clearly.


> "arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
> sustainable-power for power_allocator.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 6331bec60b43..c6dd81d529cb 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c
> @@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
>  	enum thermal_device_mode mode;
>  	bool enabled;
>  	int fall_low; /* -INT_MAX while FALL[0] is parked */
> -	/* Last requested window, protected by the thermal zone lock */
> +	/* Protected by the thermal zone lock */
>  	int low;
>  	int high;
> +	int temp;
>  };
> =20
>  struct acpm_tmu_priv {
> @@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_dev=
ice *tz, int *temp)
>  		return ret;
> =20
>  	*temp =3D acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp =3D *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> +		return -EINVAL;
> +
> +	/*
> +	 * Cluster temperatures swing faster than polling can track, so a
> +	 * two-sample delta is unreliable.
> +	 */
> +	*trend =3D sensor->temp >=3D trip->temperature ? THERMAL_TREND_RAISING =
:
> +						      THERMAL_TREND_DROPPING;


1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
the temp down below trip temperature explicitly?

2. Example. If in physical reality the previous temperature is 82 C
(let's say two second ago), the sensor->temp read one second ago contains
81 C and trip temperature is 80 C, then this func will write
THERMAL_TREND_RAISING, however in reality it very much could be
THERMAL_TREND_DROPPING.
Why THERMAL_TREND_RAISING is used for such case?

3. FWIW, if you have base addr of TMU block, you can try to find registers,
if they are present, for direct reads, that track so-called PAST
temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
You can get up to 15 previous temperatures. I am afraid that some dancing
with calibration and trim data might be needed to get meaningful data out
of that.

Is it worth to use them for getting the trend?
Or maybe ACPM has a call for this?

Thanks,
Alexey

