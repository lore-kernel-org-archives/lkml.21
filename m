Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.78.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251587;
	b=s9HZEh127JA23LGz7iVnpYa96Y7CqjXppr1q7v9W5Mn9JWyIlj/id67w9K69nuv6ZHjZ
	 4JJR58ypAvwliIUhfXNRvBIaEYvpzAdkXXZhJUfg0HmqmfU4VbeE+7CMKzSwCtKSOm9Wj
	 lerme+1d86i5J5sI/snTkKxw4CgPl1HFOYqX36gGtYeKjOruT6kK2VLWZH9VA0N8Ezr+5
	 +XQpPP1JbvzT1AjagU1wOq0ij0yuUlEz+0jeso4WlSPAXzCuLy8uyJj8K/XI85GQsDwte
	 NspVZLANZXZGiVcnd/k3XKR/3tfzACBxbmORNqSdRBiPlNXum6DMSJ+/aCsk2qKYIKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251587;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
	b=KthB1+4qANeLQaUkbrncGqyWkAjwNm3UGkcr+jpIYU3Cy+MZw3p/oE6eoRPIRmhg0O8t
	 ZnLa9ZiiSGM9JzsR31PXNbmbp2q2PiUX48z1zuAvN5c+v0L7WxmXeviPpzDlsuuFkQ1MD
	 8ahfaWJLKwgFlXlKjYj6MC/zFM0YOsglIKn1R9AlgFQSFT5cfK8yI3/hengE9xg/UQH4g
	 9/6mz6q4+zQ+ZlQpG5KDdzTzfVYeKEwcYvKfmLByzmHTfdzyT2ASOD7mYsMz6ZQi+Exz0
	 2fFQTqqUZs5nFKM7SBoVSnHYK4RTJj4gNGYUSFQirZ19TVD6e10sDbBPKHd4aFGHK1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.78.111
Received: from 9.mo575.mail-out.ovh.net (9.mo575.mail-out.ovh.net [46.105.78.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAF9606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAF9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.43.105])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4jp02M05gHz5xpK
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:59 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-fwrcm (unknown [10.110.178.59])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 6AD32C0DE8;
	Mon, 14 Dec 2026 12:32:58 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-7ccd8bbbb6-fwrcm with ESMTPSA
	id XJfsDfrhH2u5KzUA9To6vQ
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:32:58 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S0032556fe6e-ef57-4769-9449-22775aae72d4,
                    EC41BADA061CB7C1022A73FD914CFC8E104BB868) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:185.13.180.223
From: Adrian Arjoca <ardox@axos-project.com>
To: jic23@kernel.org
Cc: ardox@axos-project.com,
	bentiss@kernel.org,
	jikos@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Mon, 14 Dec 2026 13:32:49 +0100
Message-ID: <20261214123249.48423-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213184806.39863534@jic23-hlaptop>
References: <20261213184806.39863534@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16283327406006790741
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFWH39raSRSzpYc8aSI2JJmVGAliOKereyD+NZ3XeGA4aG2RMfvjiwAlySPUxQgwUIwC0YdBpuLmxM86pWxFsN36Ky2nGh6pA2ZuOoSpWy/ShkiUEfYEqksWya8bWJgCghOg4tMhqSFqwphZuB9DA/S/Y7LMGLgafvTQZh8eCYFjZOpO1MfQKgP8BBjoOeyWpdSFtGb30tTFRRNO1RhgXGaRo4bZJcKds0VYd42mHVOeGRR7DKaIlVdpen+ECT7hEgjp30+Yc2+e9TPUTtgtrcTeE+0v8jbl6i7XaXEvpBjSb181em6JY1PewzDdwwY4vjkvvFQGgilp80/XcY/VcGCGWX/1B3NatgVE/ZVedpHOSheTV5B9YZF0IZWYLp7auptE278lsKMZcl4TEVo/tZ3jPmSDyzmVi+FUN+PVa5TB6bhYlR6KUAhZkOllsh+rwgF4OutMif83hqZOpqvrjlmsLW7+7cXWS+/2Lv61RheVAqGKvcERiI/1EF8UduJ0vFBmEyYcJNhrfjPsa6vbWwEcoP0nLkitCZjZ34zs4xjLO2eVVQWHgiXqvqySwxy/glSdY1c6dcUNyQezstICiEc6hCMPwWxWbYA2GVPCM65hkb9Tyxf1uUjfMS374EdqouPmT6TQu03WEHaVV5dyEv1585SjIZPaDbkXPteFM+6ow
DKIM-Signature: a=rsa-sha256; bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251579; v=1;
 b=Nsec63cxJ2TsUnk7xP9r7PNCU7cpBQxpYs9AYx4XQt7WpHpc4Hn+zJYP9HfwX0WKHZWEJ5e2
 9O2MG+WT0iCLo6AVcEEj+ArsZH7IMrvwlkIYbQXuVORx6Ubc2VRyC6DXORUouOlqqf8e4lCCT8K
 WrAUVkPe2VPBINSQ59rbOv+B+1VoC4WokUWyWB2J2ZZ0STtlyhI4+gc2iTpH4f2SbOwkBMq3/wN
 B+uC0bPrzrQashusIRuaSCCG3Ax0+pM6eVjjRF67Bb4Mtq30Llm1VpBgDCFWh5V/bNEZ17UsShw
 Y7Ea7y7FKXmWRhWEmRvM9QPUMWfnEpgNe+fG9X2JMBHrg==

On Sun, Dec 13, 2026 at 18:48:06 +0000 Jonathan Cameron wrote:
> > Proximity and human presence sensors can report out-of-range NullState
> > sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> > is uninitialized, and may declare either signed or unsigned logical
> > ranges.
>
> Makes me curious as to what they return if the sensor has full range of
> the storage. E.g 8 bit or 16 bit?  Do they just not return the maximum
> value except under this condition?

Per the HID specification, fields with the NullState flag intentionally
narrow their declared logical range (e.g. 0..1 on an 8-bit field so 0xFF
is out of range, or 0..65534 on a 16-bit field so 0xFFFF is out of range)
specifically to leave room for out-of-range null sentinels. If a sensor
declares the full storage range (0..255 or 0..65535), every possible value
is within [logical_minimum..logical_maximum], so prox_value_in_range()
always returns true and leaves the reading untouched.

> > Validate raw readings against [logical_minimum..logical_maximum] in both
> > prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
> > and buffered samples when an out-of-range NullState sentinel is
> > encountered. Respect attribute signedness and alignment using
> > get_unaligned_le*(), set the IIO scan_type format accordingly, and add
> > HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.
>
> What does 0 mean if it isn't an out of range thing?  I assume
> zero distance, so touching the sensor?  Superficially seems like
> lack of reading maybe wants to represented as a max value (within
> the expected range) in the buffer.
>
> IIO generally doesn't carry status meta data because it would require
> significantly more storage. As such we don't have a great answer for
> corners like this.
>
> We could define a convention for read_raw though of returning
> -ERANGE to indicate out of range values. That would need documentation
> and might trip up existing user space.

Good point. For HID_USAGE_SENSOR_HUMAN_PRESENCE (boolean 0/1) and
HID_USAGE_SENSOR_HUMAN_ATTENTION, reporting 0 for no target makes sense.
For HID_USAGE_SENSOR_HUMAN_PROXIMITY (distance), 0 is indeed misleading
since it implies a target touching the sensor.

Would clamping out-of-range NullState readings to attr->logical_maximum
for HID_USAGE_SENSOR_HUMAN_PROXIMITY (and 0 for HUMAN_PRESENCE /
HUMAN_ATTENTION) in both prox_capture_sample() and prox_read_raw() be
acceptable? That avoids breaking existing userspace with -ERANGE while
keeping the distance reading semantically consistent ("out of range /
max distance").

Thanks,
Adrian
