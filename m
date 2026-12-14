Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.52.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251802;
	b=Lzlok11cnS2ayQXSyEFQi8xC9+QfIuQgZFw68UhDu/hXpryoVMCYbZX1l0+MZ6rpXLpe
	 ChPAn4pOmd2VYMLZFDvLomMiE72tEItA+wKPJjjmDmDpq8qk4LCuS9P1d2sW0Fl7EFJTd
	 l7zO83Zs4p7URMCVGVL2SsYVwQesljIvKZBBHRvF1mSP9lGqHwxUDfUFuZqo8b3rLvsBy
	 QNxavyn+EYqy6dMcG++2+UreSC51lS3+K4i5eunQyln+VIhIcXgUNLxdD5/VxoQnsY16O
	 Tn8QCfffGhtwyGL5MDeShWyx3QwIra7+s3r5+58gPlEkXowXPdfl8YbWKUMp3i4Vaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251802;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
	b=0bfvuxESD93ffgqOqb62Kb2Bz2yBWmYkPRuLgG2Wl5EC5FTKq1znWIy3OWR+VWgY3ekf
	 JRA2QAxFibIhZsk7vSJPyv6JuEjrMO16o655X+6OWWnMgMFOC4OQN67OZZZK6p+9uPwS4
	 9WxGe297UDujqS1OzxGRQRHM1EayPkBQqWA41bvu0eoghdl9vg0dZXCSAB6oH13X6Wbls
	 AITiJbcBilxvvWwzwVZqmzcAV9Gf2Drzo8J+53MgPLAGYxneP0/1f/K4A1N3iubJfKsMO
	 ono7faYVje9ZQtOijn2v9RgLyhiCUcUn3KIcbLCzbzf5Xt5zpeplZ97dCGrFDGYiFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.52.147
Received: from 8.mo560.mail-out.ovh.net (8.mo560.mail-out.ovh.net [188.165.52.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E30606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E30606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.231.96])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4jp06V2RjHzBG6C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:36:34 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-v6q2x (unknown [10.110.178.32])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D640CC113D;
	Mon, 14 Dec 2026 12:36:33 +0000 (UTC)
Received: from axos-project.com ([37.59.142.107])
	by ghost-submission-7ccd8bbbb6-v6q2x with ESMTPSA
	id 4YnXJtHiH2v7QjUAQcvvKw
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:36:33 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-107S00176fa34bb-92fd-4c82-8ed6-b571a2063e55,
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
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default low presence threshold
Date: Mon, 14 Dec 2026 13:36:31 +0100
Message-ID: <20261214123631.49292-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213190001.19e397b4@jic23-hlaptop>
References: <20261213190001.19e397b4@jic23-hlaptop>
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
x-ovh-tracer-id: 16344125999178050133
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFoVDfJPYT83uMQnM3eG9/fAAyubXfwhUA6vawYav4b8gnmXSfAvI2NATPo6rJFvmoLfrHoixE9kt4eUJI2XrO1JDi1qR063zbjMDBPbCTpDu0ir+N3ml+FJDuVjx6OSRF8W9lME1EaJ9ecGN8NjiHVXBzVLn/bw+bW1bHvLiZ5uL8d52ATQd7iNlaq0eYcZxoHzyS4XvEcebxq5bY/zV4vPomv+qf2whwGU7hbcenkNy6iE8moQWDvfzbRPxvASzzPPtdA3qdjTsxyXt12x7iD8VdgOc0OwNApf8/fBJP8vJBPwZB4GG3aK4X9TU03eRDFCbeuj5aB/1ji7aeoG4/AYaJI3Jd6jyXH+WbxcEt1NxPgFKExeqQUlKOpbwCDJbc7Kq7SMkQI4I6J3N200BMh3Cq9AjlXKS7SH4AYNSiR6Ofi4SZVtdDGAdUoHN4EKdgj0WXY3BVMqrSybhMQvYu0Zf2tTKjVEAQ+PLn4vD5hwW4Oem3qhPsFcXFJsVH9e71KzWx7VYn/dOie5cw8LW8UKaLXVUrDGtTxj2l4OhJ1tqEd3gbgQiHcvsRZlwx2B5FVlMSpGL/ZlY8enZNLK73UryU9LbKAh9cnjWE8LFjsj/cYL79U46ukOILOKaKulXREOfApRZQFGo3lL6pCqaWMxFZ4/U+1/82Fdwk6nvQYmQ
DKIM-Signature: a=rsa-sha256; bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251794; v=1;
 b=k1+CuGsu4zX/EKu4mr4nmENe267k/pA87w6htDs8Py9ou1x0YVvsvPc22+Ak4QVjAIDMfrUs
 xhVpcJ4Hjj2K+a9XZd2MGM8pCjtfQMsy8NUb+CET8hEdGGTrg75XA5CTmGp0nPk3Jef0gm7b7bG
 caiNreTw9dxWWVUAlYPh+kz11HK44XJVDslI5qVG99ASfjHk3LmqNV2wQMxAJYZCPbHiDJ6i7zy
 D6W7JCFnKQ+J3nO8oiYgtuhXZbe71LbaFo/WbmVIa0Z3X7906JC3PcPlWfwGAkAVf6f4iCFJTjH
 6kVLMYxAlGR6mPpA1E4AdgrOSMKEgFr8rBMXXLuB5PquA==

On Sun, 13 Dec 2026 19:00:01 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > On some HID Human Presence Detection (HPD) sensors (such as the
> > Shinetech ASUS HPD sensor), the low presence distance threshold
> > feature defaults to 0 on cold boot and after system resume, preventing
> > presence state transitions from firing.
> >
> > Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> > resume; if unset or out of range, initialize it to a sensible default
> > (1200 mm, clamped to the device's reported min/max feature bounds and
> > converted to the attribute's HID linear unit exponent).
>
> What is the impact of it not being set?  Can userspace turn it on later
> for example?  I'm not entirely clear why a kernel fix is the right choice.

Without this threshold set, the firmware leaves it at 0 on cold boot and
after s2idle resume, which causes presence detection transitions to never
fire at all (presence stays stuck at 0 regardless of distance).

Currently hid-sensor-prox does not expose
HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW via IIO sysfs/events, so userspace
(such as iio-sensor-proxy) has no way to configure it. Initializing a
sensible non-zero default in the driver makes HPD functional out of the
box, while still preserving any valid non-zero value already configured by
firmware or userspace. If exposing it as a configurable IIO attribute is
also desirable, that could be added on top as a follow-up.

> > +static int __maybe_unused hid_prox_suspend(struct device *dev)
> > +{
> > +	if (!hid_sensor_pm_ops.suspend)
> > +		return 0;
> > +
> > +	return hid_sensor_pm_ops.suspend(dev);
> > +}
>
> Should this be using the pm_runtime_force_suspend() helper to avoid bothering
> to suspend the already suspended?
>
> > +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> > +{
> > +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> > +	struct prox_state *prox_state = iio_priv(indio_dev);
> > +	int ret;
> > +
> > +	if (!hid_sensor_pm_ops.runtime_resume)
> > +		return 0;
> > +
> > +	ret = hid_sensor_pm_ops.runtime_resume(dev);
>
> Similar to above. There are helpers for this corner.

Makes sense, I'll check how hid_sensor_pm_ops in hid-sensor-trigger.c
interacts with runtime PM and switch to the standard PM helpers
(pm_runtime_force_suspend()/pm_runtime_force_resume() or equivalent) in v3
once we also have feedback from the HID sensor maintainers.

Thanks,
Adrian
