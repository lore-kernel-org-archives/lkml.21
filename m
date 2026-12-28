Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467826;
	b=XJTXEod4MMzn74+IjCN9/ECSzgLdfM/aZnyBUdyBxN91tAy5YHIwD3n9UwtF/ogjp9RG
	 Hdz7TleVH6fvIILiGIkZDl5Y1H6lyUh1LCf8pq/2PQLarRzgiRrXFP0IJ/gaWa0+kcvrR
	 EdCLHeCdoX+Z7HJ+9JJXB4+i/SUNh1YKZl/bwxxloctBmLEiiy6kodQXfPlz53YzJAl5d
	 GyxSYSid5FNsKEeAOEMQoIDrJTU1Hx403RLoBDXZ//DdB80f8CtiJHeH68aALOiC5yCe8
	 tOFfgYkbI7o7UiMHJ+E0hVJXCV+G0rvP1LwHgiGsFSXsYtOupOE0J+pc2s8SMltskPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
	b=NhJR1SYZAVx/YesXbScYRK7aJ+QYb8zC11r67BWkUKFvRdvzqZn+oBUgbtBD5swHzNjv
	 Oe6tx31X3PI+NnDhbWMuBlH+CnAsMv05U3LrZK1D1jrD4Aqrf8sKxVU5j/5ZWSBytAnB9
	 114NXICa3IFtHMMYtmqgoVwZ9rxIO7qwFL3ciXZHjqwrfPDfZY1LkghYiFqr2Z19pOzJZ
	 z5YYPgJ5tI20WdWwlhAlBhGarzUxssQqGHR0m0XhnpgXyrLF4tnqH9SVMeoVBuea1ISjp
	 klOCKsz+wMKKSuysokPEUEzT943tFzescrrFLQQWR/Gcu8kYHni7JwU+mdoQwW/K5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cpuLv5Ke;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233CC606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233CC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cpuLv5Ke
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59f8a10782so570176966b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467824; x=1799072624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=cpuLv5KeeltUp5wCRd2UR0LxtN9rheihGa7Rf9YsIHcrFvSkx3Xo3lFLyR3tJxHk7B
         6kJcZPEXHXUH0bbXL87v9StnvAvGYRBgiKClGGI7O2KEXYqfwjQ56kPXj752bzA2tOua
         6D0npb68vyuupKczKWZpnw2hfww23LnkwlwgkWB/viLOAGNxqVG1g4kkqqLWC8W4BycO
         xGX5HxxXdZ4xa9UY4wJiVBMW1DXkttvEE5MwLNYtDN8cFYcAQR6kLYrFZDEKa4o6mtmb
         UCivZRr5NNbhWGYF2jMUcwAeflnOfuB1jsqepBE94MGw5fL4fqI/5V8kqyCQ9nPMQtzj
         H1Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467824; x=1799072624;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=VzV7ZWjRJovNiXois/+XYPrTOXDWp0oFKXoE5nF/03J/ZABQFecH8WP+IyhLxZf+Es
         UQU9tMWJsLTuMOYg0YUj9FpETa2ocyt14QWXZwZq8g82laM62fwXBc2lkxBwn53Nousa
         GotPD79fHezuysPssOw9U0vveo5F9T5r2X2++ZsESi/RTk0WFF/rDH18ICruw71nwABW
         ANr7+bE3dUAx56n5mPJAGg4PxDrUwYfpoROdTNNaNZHw9QHabUz1VKvJRI8BI4Atw8Ab
         8QwxNdu/YVE6L4ArVuxsp7MdKRKKumLelYZEz+o0FVap4ZfPEfDXpB7vxxP9byxELe2f
         gEdA==
X-Forwarded-Encrypted: i=1; AL+hErElqrUhLW1pI2OYbRKQkEJooHm4aB9vssvZUUKZ7Wz3gfDzwz2EN6WT40MRntfWvRKZpFkP/OBnHl/CvMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPr8ADdtLJNfDcTHDVCLDyILRgYEOcxyC0jmgzUNVzMxppR4/4
	Xgtol8fqw6B+L/RZq+Cnin+pHDOA3ZWzndFYaEc8pZNt3L9cOejHvvVZssTZXqai/w==
X-Gm-Gg: AZFdTZeuy6hysJWmAyGK6M1NOk0Qw87Qx6sOJwCuukBI7mzV+jwSH9BjHHx082yV+xG
	AtKq1EOGKm2YFO/tHjZy5yRCt/JdjYyPgW78xM3eSaH6Hql8bRGGYdeI01Y4qWSPdP9rr4V8pjf
	zoOLC0i5gMSjYKj+klDg9pZAqGaxYqMvKY6GIUK/r74K+VKRwnQ9ReC0yXOP6LWmxQFDXiNX36o
	o8nlwSn2gEnBL6mRtoQa4dRAwN0fy1XX4Syu3kaDZgaclkagSb4LkowqxhWzx1N1sqf8jdcxTG+
	nzpenrvk1kf/sbtjBQNVxi8PdapZuh5VFtbujRF9MU7hcK2VmbLgt9jxczuNzsv3GXd3E60jgUI
	RWuyXBDeUQBPxB4S9EGBF6hzD9Qy9uN20QE4js+bWCbjV6SRsH5PaWhZYaCNWN1hyBacP7LDSOA
	QV4H3v3IDGdBqRlX+pAIuEhuDl8YYChmGeYx9wkJ2UsVzHfndf8sjb7FJWU4vI8+YA+k1/gUDvi
	MEN4xkB6xSCaHwpG0jZ69ylRyZL8LBkdjR7X3IuRVzj5JR12rx081WivqeM7cNOMiGfFLa5jCPn
	h05TA2T/56xOo24Ia2MnTHqNMCOXKwk39lg4CEtc4gDUD1WYJUzpPYiLhtkBFv/IJ4r+mdIHZxf
	mvGbKg9xPToaJlkg3ULE5ILW328u+Z1msQAyUlAN6LAZ+Jb6Fq0vPcHJ0HUkvBGto35ecnJ0t9W
	XNkk2ZvIducTu74kKbqGbV927w60d8OxhqMs/y/vYpR3c9hlMpfbjlQC58aRRxoZ2qNqvIolZOf
	5OnTEj6FMMUK1d9MuMMf7tqj6JuhUsxItcwbWzHNWC2k2OmgDB6qRvj+KAWkigdiQYnRWUHLy6X
	sw/6p1WUaKf/MhSP9qgkU+5JsHzNIs6rBV7LUNv8gCTrUmAWLfMRume/N0g4YlA=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1216854866b.40.1798467824516;
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm764465866b.80.2026.12.28.06.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	nico.escande@gmail.com,
	john@phrozen.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Mon, 28 Dec 2026 15:23:42 +0100
Message-ID: <20261228142342.1262144-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
References: <20261222201106.1923711-1-julius@bairaktaris.de> <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

It does on my IPQ8074 with the same firmware too, by less: up to 336 in
24 runs of 12 s with 545 to 173194 retries, to a VHT80 1x1 station. The
largest gap came in a run to a station that had gone away: v2 counted
5523 retries and mpdu_requeued did not move.

> I don't know why the IPQ8074 firmware reports them differently

Here the difference is about the number of PPDUs that wait for a CTS
(response type 5 in the flags of the completion TLV) or an uplink MU
response (type 4) instead of a block ack: 5520 MPDUs and 5528 such PPDUs
in the run above, 340 and 340 in the load run with the largest
difference. In both, every PPDU where the TLVs differ has mpdu_success 0
and an ack_ba count of 1.

> Taking the larger of the two fixes it here:

It is right here as well. With it iw stays within 13 of mpdu_requeued in
the 24 runs, and shows 3 retries for the station that was gone.

> No PPDU had more MPDUs acked than tried, so the "if" doesn't change
> these numbers.

Two of my runs had one such PPDU each, and without the "if" the counter
goes back there.

Julius
