Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.72.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636571;
	b=3cOq3dxtwcI07bgVLKJco9AZ/Yn/uW3dqAh5CEki2LT2w3ZedxqmuRAPMVftWxTPr3g6
	 QpWQh1t9IF9Tj3NnISpXLT9ZGvaMjZOrE1YgXIbjNim1JhZbKPwBMJ92SODKLJYEC3I9I
	 z7PAFTVdAXrIvRBaJQ+yRgxVyjNBM5v2cj8SgBLK9gqCyatABNcj8NpkNguHcR27gveaS
	 EWObGrkW7yd5yTXoySiDb+Yr8WN2G3v01wVq+EKCcPqNdPU88R/3BYRH11WGY0nHriG8y
	 lKqMcpMsPz+dW6Wai1W7N1ZBhZli4iDNgbrbhaboneH9/gPtGjr2lrirwUHeqEouk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636571;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=9GgRwwe4b9CFDY+nXSNxvUYvV2FPycTc2odBjFBYl+0=;
	b=lmfxj6aro3Nxp9mxrxdWaSk0jcLHz7HIJkmTC8FRElQx5ieuhXUpmvCJfOqc2FF9v9WI
	 HcJtvA5XjO7Zs4rRzI1bbAS45HZQsUT3Bu78+db+QbuffAGBSbxEqO48+Za0zFJp9z9zL
	 1wEj8w+aIRrmm/tvakvos1v0byEUw9Vq/pr0Zihn6/yGEq52+YW7u4vrd6x0iN+GvH54a
	 OCqyxt85GTwMuiaUBbVkUJUDXlAYb4q2bLFtu8EW2ToJLbCZJBciqpmRjMpQl6LHyqcpg
	 8peRFtVuXKBgMeYj0HP2OJbIcNoTuBCNpt+MSTLm3jvCibB2RMYTL5jft1f0F+rMFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.72.36
Received: from 2.mo584.mail-out.ovh.net (2.mo584.mail-out.ovh.net [46.105.72.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CA3606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CA3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.37.246])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4jzrDf2C2Nz8BXZ
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:16:01 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-tcszb (unknown [10.110.178.62])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 4BD7FC2738;
	Wed, 30 Dec 2026 13:16:01 +0000 (UTC)
Received: from axos-project.com ([37.59.142.111])
	by ghost-submission-5ff4cb4fd7-tcszb with ESMTPSA
	id QNR1CxEENWsHBwMAEOIxrA
	(envelope-from <ardox@axos-project.com>); Wed, 30 Dec 2026 13:16:01 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-111S00540e93c25-4e15-4a03-8305-c478ca888859,
                    E03DE417A2298C30D69F14E6336AC09E6FAAE612) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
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
Date: Wed, 30 Dec 2026 14:16:15 +0100
Message-ID: <20261230131615.28714-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 293015450818439765
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEVbZy8uVxgyBCCKr6QrR8lYk/o4UnwI6nDcMAbifMty/xKWdJNu4z7CJpM4j3Lf779RnzpHiHEAMGGZy4/DwTeJnNa5/Im9l2PYNAetcGKYbhMR87Crd+Tt6m86hkxfue+EX5yisafR9z0jk3y4erXVRUs2L0LOVnp1bh9/MH9hQF6nase/uAwdafbqSVqtrNJR8TnOMMwrWkZwT27IoeD14aCiniK6lrVCneo01Jbty11hxAnfKVovIjvXGJzc+k0vRxg7aYCsf19RBjlHNuuUrJOPPrlcBb9E6p7l+LRERuq97SncoR8LpBf5W13jE+W6lIDcgRNokXLzCodjikdjGJWbM1UJZT6kX/7xAXfE8K8jq/i3NQdtjUN2DNezjIujdiNJ5J6lIXKJIF6EhDLEsNG8zmRy65Su5SVwJztOSFEFrvODRlH+2/Ywh5XjsOwICoNbZffljW0Y1D2z8Gqe/bFOCHFZTAanjIr3ssEg+xwt4DOWGB4mlklCFWiJN5B4fiq+RdCPWJ4YvIc3KwZUXWC0uNJxWf/tjc9uXZe+yyIT6ngPcXNhw0+K4pCUwCY37/VankPpEECTaOKd05mlg6WFKM73LJcNQnwA458WfKRuPb5euuz1SSeyI001vuvxXvBoUzQCCG130npibCvDKVUEJpVq+wkRekI09LyZQ
DKIM-Signature: a=rsa-sha256; bh=9GgRwwe4b9CFDY+nXSNxvUYvV2FPycTc2odBjFBYl+0=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798636562; v=1;
 b=UkTiFezlBZ70Nubk4Sr8axjb9d1XD1AuaEZNWFMDEMsif6HG8OuyltX7i5I3CFSYVRCu/VLc
 +3WilW8NeCiTkLk51ktNNRi8D3o583oDVuIuaOts0m3gv2EhBVcys9zOeTNXg2tUsB3/8GsWgXX
 +dvnu8eXaUzht++i6nSs+f/OiGAFO/id0QDouVa5ZF9Bi+zcHOC0zuX2qPfvqNuknsJslg00V4Q
 SSmFPC80XTHit97Gl2z0+lz3tc17Y06g5Vv87jz5COHlYHOHR0Qu00OwXXmYtarJhXTMUbxZPmx
 ITzu0scfGrC1rfXOYZ3wMbNCRQIHqmi1S17eQ0lOCJnRg==

On Wed, 30 Dec 2026 11:51:43 +0000
Jonathan Cameron <jic23@kernel.org> wrote:
> I'd like a bit more on how this device actually presents its data.
> 1) Fixed frequency output of whether presence detected or not?
> 2) Event on change of status e.g. 0/1 value (which should really
>    be going via the events interface, not the buffer).
> 3) Something else? (hysteresis based change detection and range 0-X values
>    for example).

I captured raw hidraw traffic alongside the 971-byte report descriptor
on the UM5606GA (3277:0059) while moving in front of the sensor (distance
between 344 mm and 650 mm, below the 1200 mm low threshold):

It is closest to (3); a continuous multi-field Data Updated stream,
not a standalone 0/1 presence event:

- Feature Report ID 1 reports ReportingState = All Events (0x0841),
  PowerState = D0 Full Power (0x0851), ReportInterval = 100 ms
  (MinimumReportInterval = 50 ms), distance sensitivity = 0 mm,
  THRESHOLD_LOW = 1200 mm (with MIN = 50 mm, MAX = 6000 mm), and
  head-orientation sensitivities (az/al = 10, roll/pitch/yaw = 20).

- Input Report ID 2 (43 bytes) carries SensorState (0x0201), SensorEvent
  (0x0202, consistently 4 = 0x0813 "Data Updated" in this capture),
  global boolean human presence (0x04b1), global boolean human attention
  (0x04bd), global distance in mm (0x04b2, 0..65534 mm, unit exp -3),
  plus three Ordinal logical collections (1..3) tracking up to 3 targets
  (distance, attention, head orientation angles, correlation ID).

- Unused Ordinal slots emit NullState sentinels: 0xFF/0xFFFF on unsigned
  fields and logical_max + 1 on signed angle fields (e.g. 91 for
  -90..90, 181 for -180..180).

- Timing: while distance/head pose were changing, asynchronous Report ID 2
  updates arrived at a steady ~330 ms cadence (~3 Hz, likely the sensor's
  internal CV frame rate) rather than the configured 100 ms interval.
  During the first ~1.5 s when distance stayed at 650 mm and angles were
  nearly static, no standalone asynchronous report fired (only cached
  echoes from synchronous reads).

- In this trace a second person also briefly appeared in Ordinal 2
  (691-791 mm, attention=0) for ~1.6 s before returning to NullState,
  while global presence and attention stayed 1 throughout. I haven't yet
  captured a presence 1->0 crossing past the 1200 mm threshold, so I
  can't yet confirm whether the firmware adds hysteresis on 0x04b1.

So from the device side it continuously streams distance and presence/
attention state at ~3 Hz when active, which fits the existing buffered
proximity/attention channels, while THRESHOLD_LOW controls the internal
presence boolean (0x04b1) computed by the firmware.

Thanks,
Adrian
