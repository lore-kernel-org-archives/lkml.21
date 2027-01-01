Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767182;
	b=nrv66/MAhv85WVoD+nDNYVWqhW+puI+C6oA4KRre9z7ONo8ops239DTzMMNfYoBr2HNZ
	 5EFhG4p4IW9miQBxNJB7Oh4FbOsZiRXrAgdIAMAzt9X7WquO6Gj0OK9KkIitnLRx64KoO
	 ArlbV6zb7d+lkIVWqxXP1wmv3yKFzD1RWScOj1WyXyNDpnkgS1/9ZQhEfAQ20T0RTYOOa
	 yEKWboDa99+xzMtvmEulck5EIaFH2uFj2cfYMwXtVGBgbwmzolNVGsKqqGBCe0cG7W61I
	 p9V87wNnbJ9u7dDS5pkmKGDpmQaSIfrHg+x2idVu4x7Tbpye3oKRG+wtcg3IUzAgh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767182;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=s08lp1GebAxiMCYlqRWoSYyQUm6sseiXjZe5Ii4imKk=;
	b=WaGf3+QRJwxkMUBpzgLjrD8Umaka/WsSJGLztMPL5QrB5aKbH6d/gJX/XE2Fkpy9F+Vg
	 /MMLSlZgebaHb+ZRNLMiHUelf4vahxmt48luOmCn43+yxi1cCCuucECq/rYfWWLrqKT+j
	 2tKqEUg2/Cx81zhj0CRXgKyvrrGbE5PHU7Piepy4VhLbip/rAT4DqTX91aAD7G+F9wyim
	 S2p4/Zib/6WKfi/0aYzSfywB3pzYM6LSiG6yG53LBVYxa5mx1LhkQylnO6Rw1ootGuMeN
	 2O0tlAgrZ1pqwHQJNmD7JY+m0yIcabSjw2oF2tJcu512GZYjtNZ1AMZRYY/5nf8OFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=PaRsGry7;
	arc=none smtp.remote-ip=57.103.89.154
Received: from outbound.ci.icloud.com (ci-2005c-snip4-3.eps.apple.com [57.103.89.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E748606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 01:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E748606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=PaRsGry7
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id 4E8C518001D7;
	Fri, 01 Jan 2027 01:33:00 +0000 (UTC)
X-ICL-RepId: 01a2cee0-f9fb-75e5-acd8-99b8b05916ce
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798767181; x=1830303181; bh=s08lp1GebAxiMCYlqRWoSYyQUm6sseiXjZe5Ii4imKk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=PaRsGry7Z9qKsKSS7ceOoyfnEEWx8sgJv6zLXPgu48RnI9H25rLs3a/u9tYbcLHi1zUG4GMk/b6Ep/QMYdrzKpSJb2O6/0yfHIx3u4X2r1mw8cxK6LQJQoKvo6H0jUC0bAuUiSzeaV1943TETbyM0Mu1IBd4QLsfFE6evJrEwIyUeyZ3lsznZLz1uTbb3ftX9CdfvHRqF/OJpDbCWnHn8JvfzIm2i6rkq1H2keY4yLIfdwbU6dttOC45zVSzLAzkp/Zet5bZksa4C/2cUkn50q0f2oJp9A6s79Un+8mblcOVoEhTmeWw+Qg5eB0VS/CeUxSbIy8690o5t/WGnmeafQ==
mail-alias-created-date: 1440949576000
Received: from localhost.localdomain (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id B084B180018F;
	Fri, 01 Jan 2027 01:32:58 +0000 (UTC)
From: Aleksei Riapolov <tsbol@icloud.com>
To: Melissa Wen <mwen@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/v3d: Don't arm a job timeout for the CPU and cache-clean queues
Date: Fri,  1 Jan 2027 05:32:55 +0400
Message-ID: <20270101013255.13375-1-tsbol@icloud.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-GUID: Uv6bTfIy_sTKeotsnosAB65mDqsvOw62
X-Authority-Info-Out: v=2.4 cv=UNZIjyfy c=1 sm=1 tr=0 ts=6b37024c
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=YY_-XKmoFe4A:10 a=x7bEGLp0ZPQA:10
 a=RjkQatE54OUA:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=Ov8Tim2OtLt7Q1VHhWno:22 a=VwQbUJbxAAAA:8
 a=v3ZZPjhaAAAA:8 a=c6Yztzlhs1MeDkyAZccA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAwNSBTYWx0ZWRfX/t92SKWQR7dt
 y5uhVQSwuKwUp7gH0wtQl09Y5OJRKmuStxnnaaKlaBNW0AY1eZ/v0QC2QDwR7a3VCvqy1gBv+kI
 gdSkfiP1VTT2e5NCNagEc452PuYx8uA=
X-Proofpoint-ORIG-GUID: Uv6bTfIy_sTKeotsnosAB65mDqsvOw62
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAwNSBTYWx0ZWRfX/i9r/lzVFxlN
 7E70jbK0GjGABEbv/TrVpCT9wgRHGs99z0JxxdD+d4iP8s6ftO4WQK1ZnRAm3TSsngaNEL4cGfL
 HPwgNzIMo0Hke5TJlsHsCO6ptOY3gFkO+FULowJCqVWVK9LjEfD1jRunQYVWujqxr31WKxbHA1B
 o1oHyu9CO/R/Scy/odXmprlYBXmKId4QqmVSL2O7wI42pKDchQ89i8lEXg3Ae4BNgCT0j2aVfar
 pLp/2hCW/LuTRfgdGN6fno7G3ujPeMV7IgHOSNShDezNww4wB1+ykXqIpEdma7zDvndxefblBb5
 VE7tlcJJSFyRVtcINcbFyVMSt8fOERoQ6PYbyCHekq/BmWI09gs137t3lk51WM=
X-JNJ: AAAAAAABkLl8mvUzEK4kV1uN77wGteOXng8zw6YHnx4WQ01R3MYzLSuaeDb6/lf43/Foro
 Fm+O0m9MbLS3jp4GMHSqGp8X1L4WL+doLDooBhe0GN0CAVvEmTenLZ4OQ+G3scqgRdqzxs
 JSxNARzJAMfsepX2Q18QRagz40PZLJzguSoeIWrbkkM5lyDZUuX2zrvx7yXzd3wHuX+eie
 q/zuhQTDzadHJehPUeuo++hL2kmf2fT9aZR5isFEjxTr+y2tkQY1Q6nAkFM0zyHd4tgezH
 rIMMYQ5BVu1FdVen4bLydlBytK+7YLCP8UlaO12LsJAj6epRCVzRrGnAV226pvYliVq28f
 nYfbAE4QCbUi/1zv2eEERSsxqoIzZWD1BxhLfXeRf88FbgKByc+yo5PNnZ1BJkcslsN4aE
 Umd1DMEgYzour0e7eZgY5occ3hSJsKCC2KDGjgndz1QoyBKWIh2UaVvYNoYAkxt91G3lO4
 3iv0S/vboUJ6WtckMBHU2iiHwWbPNZGWgUeNmSdL/amlzXUgG+xCQZmNxGmU++NpAHd98n
 IRn5QOfzeU8ceqt+EgoISOJKSjf9zNcuPdvYn5MZejNG5mRIMmag5ev3sLZXh1TYSMqjCJ
 AZ+3+Mak1Av/ciP/apNTVqWrA1yNCWyNknsfNuVLGeRhD25gJl/ZFD+bxifwJTGc1GAf4r
 VE6wxB+dOiZcEKdEskWLPsfLYcyMK0znTpvjDu5kIRLLbuE0K2mzcrw5avKOIVBwhhZeiv
 JD/tJtuLaUMkZcfOlwmd91NLW/cwoSyl7fJzzIEE33DD6GZquTgn5dIwonLGcD99w5Kv6i
 ErDHQsnYx5GaJRtjz8i7KET4uF9HwqdajglVJhpYqXzl2HswOftrh0T293H2kxo+94KWY9
 KZATBmOcbha4D1WavCHLcsgxmiBfW++kb0vvMs+eR0AbXIVuUqWyAbd/dSx14LlgI354vq
 lfBkkgc406lzTILpDPeS5r+Laypkov5WSwPgUJkEmiFQwlCdIqyHSo0EKy7vLFE+7eYYPR
 +AGEoNHe4lN3mU9IrLagjWDNBU5LVCIUhtdzmB+AL+bcCVbeXhXwYxAa1h6PgzyXvVNnW3
 +5avoNkj6RzB0hOlxCGaBlN44d2sbQAgjWVspt9vwTZVOWu8f30CXS4fhJh75ZJufykJ+/
 YwLzgcUKmoHh7ag/QvQEKDg0CIEdIRDpLAk2W+GQH8oOy9FM/1bg0+80aqiwBPoK5QxwPq
 iX+dymk7i3GzIA==

The CPU and cache-clean schedulers run their jobs synchronously in
run_job() and have had no ->timedout_job since commit 78fe02d090d3
("drm/v3d: Synchronous operations can't timeout"), yet
v3d_queue_sched_init() still arms a 500 ms timeout for every queue.

Because run_job() and the timeout work run on different workqueues, a
job that takes longer than 500 ms lets the timeout fire while it is
still running, which leads to a kernel panic. An unprivileged client
triggers this with a single COPY_TIMESTAMP_QUERY CPU job, whose query
count is unbounded.

Fixes: 78fe02d090d3 ("drm/v3d: Synchronous operations can't timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Aleksei Riapolov <tsbol@icloud.com>
---
Reproduced and fixed on a Raspberry Pi 5 (BCM2712), v3d 7.4.0, 16 KiB
pages, PREEMPT: a COPY_TIMESTAMP_QUERY CPU job of ~4 million queries
runs ~790 ms and panics in drm_sched_job_timedout(); rebuilt with this
patch, the same job and larger ones (up to ~2.7 s) complete and the
machine stays up. The bin/render/TFU/CSD queues keep their 500 ms
timeout.

Built on drm-misc-fixes with W=1 (no warnings); applies to mainline and
rpi-7.4.y as well.

 drivers/gpu/drm/v3d/v3d_sched.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index cc4e6d0dddab..b1e3b3c3a351 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -842,6 +842,14 @@ v3d_queue_sched_init(struct v3d_dev *v3d, const struct drm_sched_backend_ops *op
 	args.ops = ops;
 	args.name = name;
 
+	/*
+	 * CPU and cache-clean jobs run synchronously in run_job() and have no
+	 * timeout handler; arming a timeout would make drm_sched_job_timedout()
+	 * call a NULL ->timedout_job, so leave it disarmed for those queues.
+	 */
+	if (!ops->timedout_job)
+		args.timeout = MAX_SCHEDULE_TIMEOUT;
+
 	return drm_sched_init(&v3d->queue[queue].sched, &args);
 }
 
-- 
2.47.3

