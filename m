Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655737;
	b=EXDTrBFEdvXOWMVo/w07/DDk2aRctPENrEKsP4OI0XQMUxE8jQk1vkKSACD/94iAymfD
	 1vNY3g+jrpBzaUoArCH3y7YWU4zsXxrBc71jR9YofBZQVuDbI8bJ3NiwMzUdPwmSaEqrS
	 MciCrcyDWgEohDNDRUGbCS1C1RKLOJYBADD48jgmvqSrMZMD9uOy/b/i74GhXbY7+uR+E
	 5Cslsb4T5uRaY+3mev3lz/X5XYZtAP6MqKTJbWc7vh1lCSdw6PJ/AC/LDhY4U/bl1og6z
	 tiAmw10/6naJ6tR9pbj+I7pwhspjTTK7V8lKg1hCa9Zwi+8vWZe29sBCMzNzfBvwoeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655737;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Z6V5M0IHr4vUbcNSfQ5asA5+utkwuBV49IZ8qoCeAzM=;
	b=pBOI5u7jVTYH1sSewYy1GvNwfNDq2jvC9S5cpROW1zEnVqfUS3fBOZLZsfd/96A4HH0U
	 V5v50KdKfH3/1qRP6JrVaPfZiA5pi1Dpu0tPe9OEgqTeit3sVye32CYe3SH+ppD5CW2SU
	 pmyXwL0Kz/iL/1JirzunIKAMQgY/hom9nRN7+EsZPWoMFjUeFnlsdxSgYT4MVfFq7cZ3O
	 5QVEnmP8/2pEWQjWxM+TeNYQ9ynhuC5Re06VIXG3IiVoF1j7N51I5GkauCc8zEITyxMhc
	 g+orVHXfc2P6ugWfdA3uWD/WYlu1P/pMUEEougeFhfAtbtB5BaQLNhh6ILZuKQY9dNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RiGZk+Ac;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C660A383F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8C660A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RiGZk+Ac
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xgwTKKiWhsa2Y87Tbce/PDDnIk1FK6WPUnX4mIrqCog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796655727; v=1; x=1797260527;
 b=RiGZk+AcpM00SKUD/jlyaVlnCChe1sEoJFbrM3uo9dG4Obbp25Ztlznv7rZu7ueTnomDBnjw
 ImJSbVN9lt2t0TwOYZCX299LlHUp5sd1b087igQE4mcHxQJUxuZRmc3VIup3nuN/8/dblvY5PMy
 sVYrE65jKPmY+lAqUBFuXn2w=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 62492d6f976e05f2;
	Mon, 07 Dec 2026 15:02:06 +0000
X-Mizu-Trace-ID: 62492d6f976e05f2
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: chemical: Add aosong acd10
From: Siratul Islam <siratul.islam@linux.dev>
In-Reply-To: <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
Date: Mon, 7 Dec 2026 21:01:49 +0600
Cc: jic23@kernel.org,
 andy@kernel.org,
 krzk+dt@kernel.org,
 robh@kernel.org,
 dlechner@baylibre.com,
 nuno.sa@analog.com,
 conor+dt@kernel.org,
 joshua.crofts1@gmail.com,
 maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com,
 akhilesh@ee.iitb.ac.in
Content-Transfer-Encoding: quoted-printable
Message-Id: <21A173A6-B3D6-45B2-9210-0ECD8CC8C992@linux.dev>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 2, 2026, at 6:24=E2=80=AFPM, Akhilesh Patil =
<akhilesh.patil@linux.dev> wrote:
>=20
> Add bindings for acd10 CO2 sensor. This sensor has UART serial =
interface
> with 1200 baudrate and can measure CO2 concentrations in the range of =
400
> to 5000 ppm.
>=20
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> ---
...
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: aosong acd10 carbon dioxide sensor
> +
> +maintainers:
> +  - Akhilesh Patil <akhilesh.patil@linux.dev>
> +
> +description:
> +  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to =
5000 ppm.
> +  It provides serial interface over UART communication with fixed =
baud rate of 1200.
> +
> +properties:
> +  compatible:
> +    const: aosong,acd10
> +
> +  vcc-supply: true
> +
> +required:
> +  - compatible
Shouldn't vcc-supply be required as well?
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    serial {
> +        co2-sensor {
> +            compatible =3D "aosong,acd10";
Should also specify the supply here in that case.
> +        };
> +    };
> +...
> --=20
> 2.47.3
>=20
Also, the MAINTAINERS entry for this file should be introduced with this =
commit,=20
not the driver commit, as per convention.
>=20
Best regards,
Sirat

