Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864519;
	b=0xCG3I/235Gspt+GAYdqY0K4ucLjSL/Qbfns6nsJvqZ4ZQkaXRYb7hHjuuRWEcRKp2kP
	 8N9BWlgMIZ5aCFs/eq9FLau6XXdHPSwgTzRvwWe9Ve7fW8rQcatvKV2dvn7zBWQ6ymIyy
	 lOo8chYvRRAYiKNfa7WbOWJ6TbtEOJXFjjDIs/WmqV+c6efSMaA3sIf5WcK5bsfn9/A2h
	 4SabZKGgmnGZ563Pjiyh41MQZjFCyay/nOvOrQ7/3dfCeDru5qeRUiRQTq0EOmn05/dLW
	 l5orQmCAsre32MyJCmvopRyuk2IQQ1NJP98LQgxe0c96kXDcEMf0HJiThqcCeX5trhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
	b=hVKJjWv8r5oVi/T1MpTeazXbfK4nhyReH/cSWXNgTeNPnxmzQIE/9WkT0ODVC8Il2AAn
	 2AejVl7maBLPAje0fCC3H3J/ykEx9Fqfl2snmh6eBZgMel+oxwtk3A7uh8W7R6SODxZkS
	 Mnwjt5fDSNGcRGGOKywu96191lgtyf4JUn4fqC2SlXPpbGGWzfp4jaZZ0/GVILoQg25S8
	 kjuUsadut3YdXjBVFmbIZJa6vsdrk2gWdEwMrKSWZsjavYZfoMxmu79EsFQ//ZORXgYli
	 m4TfpvhntBrd2KuMs0JnjByefAPsqP/uXPKaFLxrp9lTHsljEF3av1TuUzi8LZF7EyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="MRK/1aSI";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863B3606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863B3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MRK/1aSI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so6121425e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864518; x=1798469318; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=MRK/1aSIHAOLT+3hvFwIqdG1L0EHMNrhb8UpHg6R7qP0+utP3KBKlDkau58NfukvcF
         wYYtdigZxX04r418JCorkWe/ggzKucAMYT738H9J8kBEvIWcovEwsaLiAfzwisY6Jqt8
         z/2m/0psWm7p+LucLcvKByW5MGUP/FgbLomdU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864518; x=1798469318;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=S/Jv1RtITz8wPp6EGZYk1lkjakkouVfXkUhl8arCM8169qsOgn6ruUn43dBl2WVnKa
         i7KxPBpS1NX4IDYMzf8CDGEtzKS10vjvoKWKmx/6137cVAzfjhVXnuNl9WGOztOcNENy
         BdbN0C6n5KYRNJ89NlGCBcJ8IueBKn32OtmcA8jyXbEQ6JuagqIXlfFjbBYJIyCPZhO/
         ajWUZhbXoS9KeOUO8dULoERfsXxNl3ShRp7j+YSAaYk+kpKXTXdFSVuGw8pNUEiV8GoX
         dQGBqxzmWYDrRtVdF802eHC+ujE1Fuca4GD6wj7QA1ZdPG6mfCen+Od0DQQmmTs62dU2
         lDkA==
X-Forwarded-Encrypted: i=1; AL+hErGFSIRyh6DySWSch1ZWZQnJYFI2DvMya3uQoKR8Ea6TRz6vB+sdd8xMUs/+KwUiowb9r3ZPJlxSxDV8lyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXz5HsWG/dmMUMQeFpBjReoPaqXw+HbmMPJRpFa9MyU3I8nHCu
	vrI9FIW0hzhOUm2XCxct/tp5R7ii83pJWH6yZUps3f7Xh6gJEuKPo99QGuuyTWmu5LE=
X-Gm-Gg: AZFdTZfwQyU2i1KNVQWvpMKZC3R3zXycspxhLsjU41Vj+quyVdyjdn0aT/0V3ecX/3Z
	SPjUXHtsxagd7mmjr5429pC8/yorm7ZYU7h5EWU+Yol1Fcctcd5YazvdMKwpq+iQFBVXr+Elq8V
	3YlRUWAJvbXR0cT8E94jRqWKs3O1bMphgU9nERfmzqGOepEfZagSWbobGus8h0bMBPyAGvfm6R2
	TAFuYWCNdlLg1PCqoQjSU/68Gydp8HcCiWUFSUJHJndQw/gc3h1Ke5fpQXaTP98NjMM5Te/YXgZ
	yPE/pYnakP7pEjsE0u17Y1PZ73lziOFo3LqMCiU9Mtl8NvlaaUuDpVs8QWI018z4GonOWvZBthT
	nOMs5ZqYUzEQsTxVSrOLvdpHyRl/GRWcU6zfxNgVZ59BU1jgWD3/7zghERhcyUYJasuOYcrJdwk
	uaTjE94ohiGW4WNy9uiLQcfq66ba28y/eYQA9tuu7Fz0UsCQhsWE4iiLh1BTA3v3Ugsyqut6ePa
	iu4dG3cf9QrQp0bogczh/N0SVXw2KQLGhp5r+oi3Jlo3kvEtDDq7XnhYz6mblp7rvbjSj4eA2bt
	jtZexribwe2AFrpmZLtnmXjUIRmDnHhkTfDRLn2CqOje6F0nvqGQizEPx00Uc/6TYEZZMEqKH+J
	JnXmyGHVdMvAMQVtDknbdVDRy5Ddu86eD0L8T1noS100N1qK3UtIzCiAAnpFlaGBSZd1ifwaTFV
	mjWNOsKnpLqEibO2zqJWw7HzP7ByK1E5+F5fru4WClwjdHW+7ikX3T/VW0Zx+zeQZHIe3othGUM
	ZNc9xPYefZFCjh7okLFc6UYMcl0k7I=
X-Received: by 2002:a05:600c:8716:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdb256b3b7mr115031125e9.28.1797864517875;
        Mon, 21 Dec 2026 06:48:37 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm173220215e9.0.2026.12.21.06.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:35 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8QPrCeYOV1PZn@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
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
In-Reply-To: <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Li,

Thanks for the review!

Li Wang writes:
>The worker allocates all virtio_fs_forget structures from deferred_forgets
>up front before sending them. For the test case mentioned in the patch, that
>could mean allocating up to 200,000 virtio_fs_forget entries at once.
>Under memory pressure, the worker could end up waiting for a long time.
>Instead, we could allocate and submit one at a time, since the existing
>logic already handles retrying when the vring is full via the completion
>callback.

Agreed, that's better. I'll do that in v2.

>During unmount, virtio_fs_conn_destroy() sets connected to false on the
>hiprio queue before calling virtio_fs_drain_all_queues(). The drain waits
>on in_flight requests, while the worker would still try to allocate all
>those FORGETs that are going to be dropped anyway. Under low memory,
>unmount could end up stalling unnecessarily while waiting for allocations.

Yep, good point. I'll make the worker free the links without allocating
anything once the queue is disconnected.

>Inserting new forgets at the head of the list reverses the order
>compared to eviction; preserving the eviction order might be better.

Will do :-)

Thanks!

Chris
