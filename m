Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395964;
	b=qYzp8cuDvywbetadihJ9qW2f5h54zkeb2bjbYN2frSTrONRHn0GwiJ4SwiDoFboYQWJ3
	 Nh+N1Bab9KUdsVgkl3eXrJ0cwcdei44cwoEUaVL6LuxWpOE0fa3RSC1JtfkjmAZBuT2KH
	 wVZWHXSB42TMIp2F4TLiZMJ7g6FmgQA+tYRh97Lb+hxHGmxAxlaHx9TwPN2zHzcpcObGW
	 59Xr++3ZciBclPjs4yQYwP3n7wpIt6uP7W/D2keMqmERfZ1UHAjz6OOL7r+3j9Z8EukUN
	 tEuZPtl8t8hrOC7Po+hD94zO8IAnzOgYC26FMx1hi3vg0rmNdwu1ZPFkTNUkbXEsigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395964;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=nYg7VScABOdIQPd47IPU6mK75iUGu6eyJwwdMQhXwJc=;
	b=NhNsmHVa6HxlETirU/DS7yPWRYl5g1V3bx1l6NKI7C9v777CfOGBtSqI24Pdh05+3pUt
	 7oCpWkzPgMV5P5F4aZai0+WcXKDbo4s4OKYgwd8xdE6FrUc7i8eOnFcFGtj+mNrwEbzH8
	 u3/R+DmAiTHz3vM7fsdJyMeUaW45IiH/0QMt0lbEWKBsTz3PWcW0weIPhRICYCIUSfH5p
	 FTWFRD+n1nKY7n74B2hGjHycEzi0EHcqgoM6kQyIj/aQv0/bgiC4mqWmuGNIwIfIOT7CE
	 nBp/H9gNar9Uh0D1uUKwttfXtrltqFev5Yg5cxW6hsL9K9dD4/c4SXjdxKkIy6aI9sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=y2EKXDgL;
	arc=none smtp.remote-ip=57.103.64.5
Received: from outbound.pv.icloud.com (pv-2001k-snip4-2.eps.apple.com [57.103.64.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A530A606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A530A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=y2EKXDgL
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-3 (Postfix) with ESMTPS id 1153618001AB;
	Fri, 04 Dec 2026 14:52:39 +0000 (UTC)
X-ICL-RepId: 01a2418b-06ae-7194-b712-39825ba3291b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796395963; x=1827931963; bh=nYg7VScABOdIQPd47IPU6mK75iUGu6eyJwwdMQhXwJc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=y2EKXDgL2RINaZ1NUfO+FMz9QhjaVWfcYUGwdQfCodJMFzHeZimUvpebLY0HTkE3jAZILBg8LtreP/P5+GeH3smL8Ri/Ftd/oYSxeAWQerygAv9LuY4Y6Fg5gZswU415/O0ienNYvLx0a4W5omhyDeGOwq8JHpLIG+EjkE7MXOF6gnAT4zMK4L3dn2bFenOWwvqWBiPhhFV1fdEfS8zVrGStSwMmPEBN9ooF9G690KRIevKHBuCxsanDHhxZcu2RDfSh+gSwtFrS4jfZVf3xrleqgxoS7PbQ6Qg6KBqlO8NdHF5p3OAuktT8n2d0upa+OBcxYnej6bc7z9Ew4Tb98Q==
Received: from 252-home.. (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-3 (Postfix) with ESMTPSA id 9CBAA1800264;
	Fri, 04 Dec 2026 14:52:38 +0000 (UTC)
From: Finn Zeruhn <fzeruhn@icloud.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	jani.nikula@linux.intel.com,
	BC549b@gmail.com,
	contact@scrumplex.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/edid: add non-desktop quirk for Pimax VR headsets
Date: Fri,  4 Dec 2026 14:52:12 +0000
Message-ID: <20261204145212.191636-1-fzeruhn@icloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261111232606.2986-1-fzeruhn@icloud.com>
References: <20261111232606.2986-1-fzeruhn@icloud.com>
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
X-Proofpoint-GUID: Ox5T1gzZCXQZUpRTRiw2dpvDts3vpiNg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OSBTYWx0ZWRfX3IHTb1MFrZd5
 ha6mu4KAqhb81mWBeq9GSWqgneAFff3EzsDcsUkMxv9p+7jvKYbyWrLVpBWKsruRbGQq8mwH+Z1
 c4NOg7CM9D+F8K6yAnY44keDtlWB5XQ=
X-Authority-Info-Out: v=2.4 cv=A635rKWG c=1 sm=1 tr=0 ts=6b12d3b9
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=UWokjQvqbcQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=Y6umjrVMwAiphxtmZrK-:22 a=yXpfmVnU24xvzYrQn6kA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OSBTYWx0ZWRfXw5aRIwYYU6r8
 H4D6Tlz7cbuag5eFS5Y7cabnvdzhDhNQ1g7yGubRxI8HTKfPYxhF6U2N8NCu8rEOT23izuHx/KZ
 0vwDfYJmQq5LX8dgFH7w9/8tcgY+kmXdz3Yoxz6I1x3K4X20FMHHw249uYI7E5eiBWPBI+tcmCX
 1TjNiVMIua2TeJm8ByQ7tT0T10W9TZ3FiTlVGt0fmtUu5pOhaPFBDr63VDSYBe+esjqMEP5pO1N
 x24SBJW6dDRztrXs1uLvPYw9Q+klpS71RMrnuQ3mT85VWSIXB6CQNxjDO1AJgUBJKxxdLx9FMS5
 kkM1K//HoX0L1LJngew3DqflSWH+ss7wYbpXe5jJ8qvyIjd372p9MPgRXkn9gg=
X-Proofpoint-ORIG-GUID: Ox5T1gzZCXQZUpRTRiw2dpvDts3vpiNg
X-JNJ: AAAAAAAB+mxFYdHPUV+Unrkgb4hkFuik/bp9C9qZioEM2E8nHC8aux0R8RRcn2Ai++KNZx
 uJPFHLeVDmH2wUdhd6O3qEE+6mrJq88Lh+S3H6KETvnOEM9Z3pHztzkSBVt8pynqrEhllX
 dzQNjpYstAuVlQVNPLYfrYcoESJPDjDoH0rTrESj0K+wy99fNwADZrZlFTNnIPgV8CoWx/
 K9+HW/NagQYcH6UpskVdvykgXF5qH+pLY8xKf2sFgM9Mu/fL1MzbAMXS09VneDnKH1v45u
 FJovHIAcngVeoqBvr0t++3y7niTySLQjt0eZdvgqxzOOXSs3TLB8Ey3rJgyjqudCG9zY8h
 MdOe5Kd0aWehbxKhVNVuJ1SF6DxQljBjv+N5ao4zRrJeFMBo9A/Ren3HemW3zta6e21QqP
 CYltWWg7DJP6QAj1VdwS/lf8XCvxT5boUdHINkVrAx1wmuAehPPGhjoSaLvB7hEQ/09nzo
 RlMv4Ulyb8BXKVVQSVFmdG/pyea0xJGPmKkvv8l7MzxxSjt9BJSmzDzsotyNaz4FhJdJpm
 2XUfPaWwTDmnCq/YYG5OMajRJMQJ6vTE0Zz92KHVg1rUOOQGm3ecFW5wXjlqG5aS6kd9wi
 hvVWT5SjpvcuvTDqT8MsVxxm7AiWYqsrBCqaFPXDCTiIyW9O3ReuB0iOonu80o1z6xvAfG
 JN1IUPrelvj7sA3csiPv4m1JzXTziCMRBkHWEDOhkOCbaGv+WI/09wiPkFXIbbGCU3bZF6
 SWKkyg+EqVM8lXLN+85nYND9MJxQdEqsnpdYgetlhjFbOLoIdgyYlQg7oXOlRYdH2fy7H9
 9FhVgBwNF2pVXGqOBQd4ZkxQazyK4hUQkdSBSlh81Wd+xCjaBohlcYtwgu+f1g6ACF8nkB
 N/4JHlEzY02sZJ1y0H4k4qRmBQNzECES9TDQFAmHBHa2wenDvle54MFPl3teTJPaV+klks
 2WcPQ5cy7XBoBRFDwBtNPHS9FldyFEmWn+8h9ZSEFnC1PP2kS+7NRJtBzHAPYxJ95nYOdA
 D00WBZOxPYoqTFrdCn6c5MbO9ZsW9yz3i0wjJ6BD3P4ayWZJTAw8ZPCcfQKUPtWsDuq4Jo
 gMC3CB1lEFb5m49JZTPrMyTDRDbRmKF64NyuYlWENscBxda6ZeT7iU519DFWkitTqNMs1d
 5cyNHgXxwhdOi8U+2t6ix8SQVmwkupiYtT8/7RkkSbb2GONChdbRPUoiVAemTyMlviNBo9
 +TWsyPzZVnW1aVULda41QEekeeMh/vxp7GGtyUA00rAcaD9mQEGHfEuJ6k8KjtyBBDIctg
 JKl0eeW/BMTtC7w2ZyoVMkqoSt8G4k9w54EIFDcvlfkgtaTvJqyh66

Hi all,

Gentle ping on this patch, sent on November 11. Could someone take a look when there is time?

I and other members of the Linux VR community have been using these quirks.

Thanks,
Finn
