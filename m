Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251512;
	b=ja81UPERsUIQ0uZeLZfubP8DGwRzR+w34SMXUgtr9rVwCGAglvx/DMk4m504yCHlz7JT
	 aHJ+ea9lAJoNhwnMMXaNpRya4wLbiydbZllteudqp1zDGlzxoNKlbYW+16NG0g971laUV
	 7wfU80LfbdXxQJM3AJoTqHc4GeDLDlNJr2Cipadt1oUNWj6FWDIQApxY6aQjWaiS8Suw4
	 aTzppfUM33Eo5dZqT8tikRSZ2b5PjoV4Hzy2joZnwp7zfUkXw3gUYWYZT3pfPwMyXt1Xc
	 SbA7y7Ct58P2JFFKenxuVruMvwQW9dZ7nsQZpQjcXmyYs/o0Vp6JR+Ky1ibPdLvFaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=DrC9QokUGL4LP7cjXsmOe84SyN4MuKuJYd4Kynot92AVg+Xl6N3sCJ/Pekl0kQOoyKFO
	 h5f3JLgFOjRHsuGnxy5rGUhPA9F/G8Hj3G66f2LTZEORvHGAO4M8Du4z4XsA1ElBZvpu0
	 yCHaSpaWKqR/sNz98/cb3hzqNT+NhGg1M/cD7e8K5sc5RLqk9WD43431EF0H1gHrlwro3
	 iQSW28FE1A4HAFu3gAgC6EW0vsNiTjaz4D7tz2I5+EcmmjWDsddpR6t4pnafJUH2qpeMf
	 dytui7Ck97f+sd/fZoxkS6fhqdlXhL/auJSO9ExiH5ep8fQg8DrdGtU0nESLBBiZ83w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4252C606A327
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4252C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so3777115c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251511; x=1798856311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=WyMxMVoPwPEBMsU6p6zp89tVYkOOu7mRO8SPh8EhFWN39//Qx1jCgpVgS9VOuJVT9/
         vtzhXH5wTto/7g4ArIml3zhtk3DfhnmiviyB1tGcdUnf+VsBjrkQCgh9WuUQPAWP2LYg
         7d5DsksSX+6O/DbQebZKot2QCzAilWbnWbzd2+9XHoLsI+mSesBw+VduEwjYYGiWhY/h
         pjYPhjXjZ7mt4/bHhI0+boLI0EFLT44327IIlzGQV8Lp+w6XJZjE+gAwOhSS7X3qGIDU
         KRSon0+4OTXJFs8aN/HivuQm1DEptuLN4bqSTwJdbrLJfFuz8f5368yAI655aC2C+gZM
         5qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251511; x=1798856311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=EPP4CvlrrSiGFjLVQaP0hSNxxFpOA51T1MxmesIB24tzHQbbEDfK1Rn9tlqkGrFzIR
         Uw7JxkHXQgOuVPviWoktTGkfykms2rhlQk/jh31cy2yFD5I7DVh0ljW13JBBjfn/Fe9k
         0V4IwZ4KjTCdVGnXLFymHgkgI3HMAj1zIwgnQTVCZJu4j7fg55aent8WjpxPy+FhXKPP
         f3pjh3XEsR1BjL4lUxfJJ85+lL3AslBc14rfNl6vPdYXl+T4ZxGgsEbJpFGEAOE83Nck
         oeurc2+pUI+r4ElmHmbkGa6ne1Damq7ZWQ3xNxaiubfl3FtkIldJKas9kLqq/AtAlrGx
         9qUw==
X-Forwarded-Encrypted: i=1; AL+hErHz2sYs2heX/NOGrRKf04GW5F4omMrM24BssCCYEWZNy4FQV9kXEBepVfOWKq2j3VaHRUt34HomaB9AiVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlGEYSXOdDUPUge6OJYGLM8cKh9G9w84CIYxNwBdc4xYQS57mT
	cDUGFlVDQm1W8muCCrMRi57DQdPNgX5S7Iv+SYT8MjVnFGALVy8Y3UW+
X-Gm-Gg: AZFdTZejeJOh+QTMb7tPR+tMjqYZpe43U7hTgMIpKdKDYK/gooCZsJZ0OO02f8m0C+Q
	c96jt8c2Osh/28xSbUVr92xzE5qH1lOyJRWXtP3LQ3aM/3FEJ4+nnuXPDgqdOZssy/kXD1aR8HK
	56EhiUM8wxOcb1m2UUZ1NtfbP2s2vvPkkwLS+LYbJTacQm8j23v05jecUXG7L8BJ/uJwTJEfZh/
	djO0QojDGASildsWe8ALNhRD2ZwuKExkoDse+7yWXZRx681wjZWUK/SefmIyoxhWKMJNJhYqdlv
	ODCGr7w091ourDhRnXDEWdRseMc/rBFsrGvkcbL55c+iVJv4MqNfZOZNzYLobsOEGcRenFHKklq
	asrHE+jVCTo+DvwNl0f+tqb8qR3SNgziOyL75Ir3MlJ7yfV3zWUkQt9y/QoSpHdJ5XR8jSloVX+
	cyfMtXVcLB5uP1sXEfa9aojdkUh9HXSbRSb5x4un9UdY8K3Wwy+W9CdXdBf7oh0WVsAzix/sqTP
	64JiKOkvcYFhNqzv/Mm3ZpoVTzgY9AysbnI03CqxJnUyw2evXbB1qWK3vdRz7f1P1ngJg0tlIum
	0lXIumlVjsotZOBiuOP0IFreV2+pb5zsOQ80w4+5DM9XEu7woxSsm10XdANwE3CR9tMWeKfaaMS
	EJJABDoklTv3rHAU=
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr13269914c88.20.1798251511334;
        Fri, 25 Dec 2026 18:18:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm52351519c88.4.2026.12.25.18.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:18:30 -0800 (PST)
Date: Fri, 25 Dec 2026 18:18:28 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8j8JMdFdqUBDdX@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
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
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
