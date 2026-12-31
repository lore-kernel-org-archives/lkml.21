Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.43.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741600;
	b=YZKKEbGZNa6TCug9woVamBOEIrkyq1mVsKM2VBjCRZYMpXfa/5yuZQEzrUznjQMzTNyM
	 KUCq1K98lCAbzAFLps+Z07hH+M6ByFgba6JaFfHr4lDc3u5giz25KLRRVsQazEWzz6loY
	 1Mncnjf99KpmET+HEAYgbnvLAFNkO6XHgY5ffmhNmnUPi1jbK4JgIWQWHCm/M7fD1sU2g
	 p1gr/9AhzTCND/XBJSovWP+NIwAnnKUfi6SVDNIIXW08iAQ/Cvgn5YM5nQ5ZhcOv6CDbS
	 Lr/K3d7JmlF7GxMzIVYd0+Q8t2/k1Ejjbnm0qVDLZoVmFSc+DsM6s06W4SB34TwzHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741600;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE:DKIM-Signature;
	bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
	b=cGFyDpTqF8uR9LP4HOXGIXUcJQXqRLd7iFz0mL2qOWLfFQ4u+e1goWDSrzNI9Tgsu94T
	 aTPA8oopXHtleDGcJbLxBrhwL/PTWVE4SSPK6TL2QtJ2OtJpmSaWky57XWjL+z+3QZmxK
	 qc5FUjyxth4dpuHQMMJvFsiCqAYkuR8H5TZj8syL1lByVfhmZ7SSliJw5gp2WlbewXDrr
	 xtPkVU9EXbDEUJeUr+7L+hVuhwvXlFsFqw9TApSPlWZvtkM/msw1XfCgYbRoKTE+baNIU
	 jMHnuUFIE3wGYP6/NdUJKqzQx0d/UdlhSFzd69/mia0U5YrKvL5FJJBrkHlSQjbPivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.43.131
Received: from 7.mo581.mail-out.ovh.net (7.mo581.mail-out.ovh.net [46.105.43.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EC2606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director6.ghost.mail-out.ovh.net (unknown [10.109.231.181])
	by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4k0b4S16pkz5xWM
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:26:32 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-q6slb (unknown [10.108.54.171])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 1AA0980191;
	Thu, 31 Dec 2026 18:26:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-5ff4cb4fd7-q6slb with ESMTPSA
	id HBMXMFaeNms/HQUAmCtBqA
	(envelope-from <ardox@axos-project.com>); Thu, 31 Dec 2026 18:26:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S0084696b617-b1f2-496f-9527-4ea58e4fbfcf,
                    E1AFDC45E35E22F67BE3F86402259F9F462CD13C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
Date: Thu, 31 Dec 2026 19:26:46 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and
 harden hid-sensor-prox
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-Id: <MW9XQT.20S3C8NF0LGU1@axos-project.com>
In-Reply-To: <20261231131900.381a36ca@jic23-hlaptop>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261231131900.381a36ca@jic23-hlaptop>
X-Mailer: org.gnome.Geary/46.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
x-ovh-tracer-id: 11409869659815078460
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEtvDm7JD1cEPJvkxWodUGlyehI6HrYrz7XkH7TGqbdO8J2sQIdyXnMRbrh/+LdXN+0hwHVR3Rj2Z7RHc7gWqIYRAqDwZJg44/w+43HS811LtJ5DgdbSJazzgK7JSf+rojVnFr1oGmtYvDrCl+GuUGUooOh2mY7iNVKptPCkYpXr8iL4q8AUl77I8YHf0uV/h/46qEDPN3GM9rpIKcZqr8/7HMjU7wDJ1mNLbucCqb2xhhYb3/0lkRAXwHKtgxkOqE7hJ+E20V0NzuTb8B7LZB9rKBOt1dRbe+4oEoVbbVgNg3SlT8yiOviIQYU2/Xac/C8WsV++DcOVPI14OoFz2JvVYbZii6G5QQIl3j7QO95SuBfHJU2EvU0CboAxUtNy/tjSmNjldjzqJsjOqMUD4OuKClMUCH/E4l0kQVxty3eB38sfjkj4pyx73IRqy10dnFyYIGcLaMuWC7frFSqqJZeGUzcfhIEOOc5cKxdKfQi/mUJmhjKjrtUDxYzrFVQY+JMEy5ydPkauG9Zt64xcFvHJlkfYuJzTCaBUTp1zIlECggJn8PUTIEzKYGNFrVc8BDMK5NH0h9rwNp6w02+RK+oMVPrx8sOrrfhiOakq/XevLGNJStNZQ/nvS1FhB1wjSjG8atfrf7KTLmrEPEVKKEg+BljpOsb/RUdQW6XSAYaRA
DKIM-Signature: a=rsa-sha256; bh=BNqWuNMS8F+WZ0zS+uZlYfUjhMVr9KqXpzjuWE8QDtQ=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798741592; v=1;
 b=FkBEyzf/iY8rIQ74w84phV3QUVXoT3F12Y7Dt1G9L3oCZJ1HB1CGHjTI6O4oN2m86T7VPtYD
 xUUfyA9k+GCq5tEM9YJfRTFAoRJ7J/Cuw6wWZ5H9ye5pw9vgFj23GGDBqw8Gva4czC1QafscXl7
 jXZl4m+e3rXEeBaYXz9IZij49Jyah9nV3mUIUKRWLuXLYtmpTWEXVj2sCSwerSvpeUVBiVUj5Co
 iZnY5Loi4cmd24nmrbvvjFbYg4d/VTwwAbW2Yh1oW2PlQDwmtrw5blI+xViDzVlPsTEnMT6Itdz
 W2SFsz8v0blpocb8SvBOsenH9AR2su3ajbPYmhVBaNyzA==



On Thu, 31 Dec 2026 13:19:00 +0000, Jonathan Cameron <jic23@kernel.org> 
wrote:
> 
> The discussion on v2 and how to handle some of the values needs to 
> resolve
> before this can move forward. For now I'll just take a very quick 
> look at this
> version.  Right now the scheme really doesn't present the data 
> accurately at all!
> 
> Thanks,
> 
> Jonathan


Hi Jonathan,

Sorry for jumping ahead to v3 before closing out the v2 discussion.
I'll hold off on sending v4 until we agree on the right ABI.

Summarizing where things stand based on your comments:

- Patch 1/4 (hid-sensor-hub): I'll split the refactor (no functional
  change: `field` local, `ptr += sz`, inverted 
`!callback->capture_sample`
  check) into a precursor patch ahead of the Ordinal 1 / NullState fix,
  use `for (int j = ...)`, drop the redundant `if (!pending->status)`
  guard, and keep lines readable up to 100 columns.

- Patch 2/4 (Shinetech 3277:0059 enum fixup): No changes planned.

- Patch 3/4 (NullState sentinels): Agreed that clamping in the driver
  loses information. Exposing a dedicated sysfs attribute (e.g.
  `in_proximity*_nodataval` / `in_distance*_nodataval`. Happy to go
  with whatever naming you prefer in IIO).

- Patch 4/4 (presence threshold): I'll drop the hardcoded 1200 mm
  default and rework this to expose presence as an IIO event with
  standard event threshold controls, while keeping the logic to
  read/restore the threshold across power-saving and resume cycles.

Does that direction sound good before I start drafting v4 ?

Thanks,
Adrian



