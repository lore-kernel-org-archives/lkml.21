Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932330;
	b=snCEo8DCkN9RhfkV5m5R648HBTjIgMeH9VSIluBwobtvAzabWKa4piYi1Lm3Mli/zih9
	 ext2hIgIx9Z86+ycEk9hR2XsUfAfLWq5TJ7P/bThzyBG2uulfsmDZ8M33Lvhj3g7M4GXL
	 jPCdDtMLWrbriB1JYNoGNJORFvPzWZUopaecqVSDIzsA52ZiPM3HHEQkmZl9fkSQ34/G4
	 Uos3nBRQEZR4MfHsnkTzvGizM0Z+DZn6I99Sokb75qxlwPdr8Asn3nLvoSfKTbnq0i6Xk
	 vVkvPW9dvd9kj/U99a6QxFaGbnTKQ6yi6wZKcwrZlufJ67xQeu97CXlv4TRR+D5Pd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ixa3J499RPYt6nfV1ndjYnkkSyWHh+lI8F1/qFq7u1g=;
	b=oVnirbnFmbZFpmSfhG71Xckjv7SY0DE+cZIKjCXQ5hPbQSluV4gI3ct8GGLkIvn2HK6H
	 K59lXpYujno2vQACzTXx58ajXjF2FX7+TJYAldD26NJNrvydd52QWcHtonJqkkLr7Pa3g
	 vyAB0DOpxeZd7ZvOzbok1+B06iAk20Az3Rq1KQbNOSevT9DNxbFlVPqn95dNXL8sLu/Bq
	 i95Q3AsVQ23dIHAFC9gZuRIjJqoxybYeayfxoFOjTBmEl+jX8uL8RIrO7fHfIKc/woJE1
	 gpWqC2bC71krLB8EbxYOBgWQGgC1xl7K3LnJ8KepXm/EC8XwljGWROfXQ1/FmuYc6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=P83h6P8I;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E05606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E05606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=P83h6P8I
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so15391407c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1795932329; x=1796537129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ixa3J499RPYt6nfV1ndjYnkkSyWHh+lI8F1/qFq7u1g=;
        b=P83h6P8IsbLpzoy4px5fj/7jwIBjCXydy9TrO32nKxPHoOKLlZKGZKveHGpSCh8oDj
         k29fJA08zb9uDEDWfy8RzNfP38iAirIkOs228jIqx1lq6+uqU7oeRRNUQFW4nZ4pebjd
         YTH1tOtVTg3trTO3MwiKTU0VZciR+N0czS2lc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932329; x=1796537129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ixa3J499RPYt6nfV1ndjYnkkSyWHh+lI8F1/qFq7u1g=;
        b=MsByzc8xl1kNZsGCcJIOJ8QcmKNH59I205tRfFyjMtIvINz4YD+YhPwsS5jBgLdEXp
         83Cil9/bOVNyw+kL982jVASGE4Pdwo/hFUSAWXbEYpnBqnXo3G+jSmBBAKymmBZvBXxe
         qWI1BT9VTS6hDZGbKTeNnmSE7i1Uk509WfWGHYcf2bFrg6pZHc4IPvm07peuqKrfu62g
         n8InkA6Qgpy1tuIuRcIf3VpEGF34zMiFjdQySaLIlxny0z13zskfl7OikOdbvChd/RtF
         yst/zKldprT3Ycou7np6Zit/9AZ1B8tXMFRL+SMe3j/J9ZYpsJ7321D6S4vYwoGi/oWJ
         5FYw==
X-Forwarded-Encrypted: i=1; AL+hErFoe8nIubhZ5i4KsnyzWL+xS/qklAREGfKmrUJekMq0q+QFUcS/T46Ye1Fujmx6aU8ZUqp4NQMKnQkd2Ng=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hlZibVTX173skgC1xXlpy8uZo6IHZGnRn1t8Rrt3EKWE/XTYT
	bvMtjvGDQMJbNEmVYrleR4tSvKT84Yyr60LVyV3yTTAa3KdmVHHltZbpNvZAlGLXEBk=
X-Gm-Gg: AZFdTZdh9KI1ScW6VtkAGBpmSQcYSF5mECll/jqQa35YI2G1RhO5Hx0tasJ4WdQifow
	H3YQY0ncL+Lsy6+88tW8QoxJ5cQfKVv89AXZWbMqaLM940kcW/d/qUE2IWOFarDzEcvksxUWYBP
	aQKLwtPUdP62PSC+Zf9odAUSJm5kmNasdW9wCeL8AaCXHUP+MalymWKrXCwMIYv+F9QnLBk6k6H
	486fa2gzFQUVzB9xZTJDiUkjcFUJp6VxIz+SbOZ5Twl7sFNK4/TC/DU31Za4LrEyVt3BG/HuFRp
	EX91H7mNnB0rfBmdqJ3nPjw3ANkWCcEKXQgLhFLMaSvvTR4qq8Q/tBYi4+8GJQAI8S2dtsUULdr
	r1grYfCRon16E7SG3NDkUxyzjDRy3k9JTCH0PtbP1CIOesC7cFHAd/7Z1B1m3JxgzNN4YTIwwGY
	DSa4ENUxc6wkRINhU7qiBxOWGS6e1x/BTLHM5KdvNW9+/op9uryra8PihQpE/lsPEuPs8Mhmuhv
	aeIlg3AlxnObBUbS29twnKbglVq0Ytt1GlToGCcpsmw8xOgUg4y1U6dX1ReLBrSm5IQ7JXVZ/AJ
	Nhec7+jNHzltzMawm43Qzn5YAOXTk28Zctvh+9pWfo3M4A2AOpOc6Wg/1LMX/rhbnODWuzHlver
	YMJXSgx6fXJD+hoA71FRM2pk6p84qjRMfdQ==
X-Received: by 2002:a05:7300:430a:b0:379:7bb6:9c4b with SMTP id 5a478bee46e88-385717083eamr35774033eec.39.1795932329288;
        Sat, 28 Nov 2026 22:05:29 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm56345246eec.18.2026.11.28.22.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:05:28 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Bilal Hashim <AeeSec@126.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: fix UAF of rocket_file_priv in rocket_gem_bo_free()
Date: Sun, 29 Nov 2026 15:05:19 +0900
Message-ID: <20261129060519.1661679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128140353.90-1-AeeSec@126.com>
References: <20261128140353.90-1-AeeSec@126.com>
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

Hi Bilal,

On Sat, Nov 28, 2026 at 10:03:53PM +0800, Bilal Hashim wrote:
> Move `mm` and `mm_lock` from `struct rocket_file_priv` into the
> already-refcounted `struct rocket_iommu_domain` (which is held by every
> `rocket_gem_object` until `rocket_gem_bo_free()` finishes unmapping and
> removing the node), drop `bo->driver_priv`, and release `rkt_obj->domain`
> on the `rocket_ioctl_create_bo()` error path.

Both issues have already been fixed in drm-misc-fixes:

- commit c3fe8795ecd8 ("accel/rocket: Fix drm_mm UAF on close vs in-flight job")
  https://patch.msgid.link/20261101073700.1261966-1-gye976@gmail.com
- commit 90035d3f26e0 ("accel/rocket: put IOMMU domain on BO creation failure")
  https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com

Thanks,
Sidong
