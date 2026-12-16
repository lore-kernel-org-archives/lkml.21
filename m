Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410790;
	b=2j0cOq6JYWJC0Cs3YkKPegmAtbBXjvfg6ZzSydwr8Dsj5zuvyKboJO/GMX1rFqJMCvHJ
	 8rGpWY9okBUyXg3vSmv9IcctHW/yQP/tUWhihyBECOVQHptFB0y3VgN9WE3Qf16oOtISW
	 zaCx740TbJ49Cl0wfsQGNLtNWR3WR8HXxQYGEFnQzpZVbmn6ViTm1GOGfFzU01P4bxkJL
	 Zez9gaakA9BwTwFaz6WrtzPSV0y3FbriiCtb4BlNkm3/uPp4AkpxwIJB9HTEt2wZIgTE0
	 tPMmTDtMjBypdpcG96UtOcibjcf2fTIaK4S/GtTFpoVIoAoo3ZVWBeVQOY7mJXzJthg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
	b=40KXsC+ujdSLjpqgxZkONokAP4gWNzrBwCcv5GFs+IEDwdEkJ2IsJNUsSLCoH8ZMV1tS
	 5xzbfyTfR5pA4c7xkjLBjkkpLibS4DUcrVlwHkSsVdN2haYAhhfsCCUNSMpFDX35D/NBW
	 IeK27ucbskkHkIuoqG4AndQDJOA1QVvDsSPNZs0eD6SF8WhY3Cw/B6HzJV6wj2aiM7hA6
	 QcvZWyiEni4NdUbWE4P3gXYuzoNW3WBCF2VLKsgBxng60eFtwx+7wnrnyWaAjeHv4ne02
	 jANQRF65jC5IVHhkiYOtAmfQIg1AP0BJQcG3pvbBpNSjHCJNcz7vNcMMXBMaPsEUzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4557606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4557606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jnLMm6tk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14955395e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797410788; x=1798015588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=jnLMm6tkxP3KAFYr+fFv90sHr1Jyg9ihSX4BxemNix8r417VooK/iXaWF+cU7tK33o
         H51dJ/YpHHrTOqlIQ6tYj80B3ytaaJwt8SoZExnNXL0J515de9DtVvUQUmaxKR9Ww7IV
         ZCRHZp7bTQ1lAZG5j2FKOMnucoGlRbB02HTF/mpT/W8+6VXkkdnEQnDxMQV+y+RuNzoY
         QjtgqNK9EC5K+B0EfHU3u1W6xmwuGmj16hnKuf6uKgNWAGBfCEJwWqLJ84ms4bBgqNOX
         eVZBTN1hQtIlN5dRj9JYIBI3kp6R/calRLkahWHLP8qNAff56fSJRlqPW31nfDF80qaP
         mxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410788; x=1798015588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yrUPmpYR1ruNYi/UVe826I07THMIPz0bBpwLNSPL4s=;
        b=GJqklAxdGRqskzXjkS2VBAFfvCy8lUw3hd53gx0CjlDktAMWttYvpSE0B/Oii77XBO
         N/G3ObtcbFq5nL8HarGo+tdr42GpjC2Ys4i4ypBD9s1oqIrzfugxwfcPyq/HKVzAXgZF
         Y9I6znH1xDL0mH7+h2lf5kcRANEL8Zjj0EzHHIz0BlYNGO8pe5lKw3JtkMHPI8R5djcw
         CuYt9+3SmBsQCf6TZT7VMiR1ktGQtqVFtz1dUMvwgsQL1GFfYKJkS3vwCJBbN806KGD5
         XgUs1d2zlcS/HYQxRMECPKhU8JYDBH7nrtILUsdQaggkyHlFUO6kvgG/ajbiTWG/UrI+
         OVaA==
X-Forwarded-Encrypted: i=1; AL+hErH2pCtmJpLAbhkEi4UdxhlW54gzDdxCHw/w/jANAbF8TwNVq+h6v3yKRttfQ+obIySt6Jfx6hnmc7YreM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERHas9zK9eyMciHEDHsPJqCY+2XbkQ9yzda3LrsCrEENzByiq1
	/6sYhE+y8Xf5EkM0YQQYonqt7GeS3rFuE04s/sGhVOghToDjfJVKoxSNYIe/h8ZbpA0=
X-Gm-Gg: AZFdTZcQx6d6KgEjzHVTbQBOraB3NIl4kPSud9/t5WIFukvlXX/MX3WzEuKBkhYsNK4
	S6pB3AfxTNuV018LPqGj70oj0oO0bn9QCxpT6q4WN2MVmHa/J+8A+AFzBbVR76UeareE2e7BgpE
	QerOKgW4hAOjIlEvoOINOFeK+zpNtcTnaEfEbHKcFw1qyRWajpNqrITX2XhWNyVUEu4fzIp3+lj
	cwoOogy0bGdNqTowEnLq1Qb9Ho66yDHPhjzutdEHFKgCYZOmDOrhhf+B3DpUELw2SR7W8iIV2Sq
	liqNqgI22dDC0+xX4CmoMdHa+nJXWbZhMro6+Afv1d6olilygitbqSvenNnJScXon2d8gxMXWRz
	U294G4BAXNaF3UIIzz3l+Qdnx+lALt8E5VsBmhnz9EKmFYWj2+Iu4otPkaAhnOEc+D+s79wbDV/
	arHwCoCuWPJnu7PIkNI6fX1Z2qcfJTS8nO3r8Xd+ab0DCNJOwwprKm6PFHNQ7U4gR79yhhq6KeJ
	UiUksyqB4dyXiazLYElmqBhNCZe+HH9PtLDPyuCePGZ2tcPHr60lGGZBFZhtp8b10PP9CEwn7mF
	wMESJEJGm8Fm98A2D9eNhXAH1pma+G26R2oy9iOCW3b6y7kUXZ8QOIpzb1gArdkF0qY9efpCA4o
	BlRntz2+3wlm2Opp+TcR4Uj7NP4BIhCUKcYLusDt7+/KibE3vl4KRBOPJHWfUTUR8hLwNEpFCb5
	CXCTS5WzM=
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr30633265e9.1.1797410787944;
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm1905337a12.24.2026.12.16.00.46.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Message-ID: <1358c6f7-f1af-415a-9570-92fcc9f276ee@clyso.com>
Date: Wed, 16 Dec 2026 09:46:21 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
 <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215134443.3658249-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 13:44:43 +0000, Alex Markuze wrote:
 > Please address the reply ordering and export target retry in the next
 > spin of the series.

Hi Alex,

Thanks, I reproduced both.  They are also there on the tree before
this series (the reply race gives the same cap_id WARN in
ceph_add_cap(), a failed target reconnect gets the client evicted),
but the fixes build on it, so I've posted them as a separate series
[1] on top of v3 [2].

 > Please mark a reply in flight under mdsc->mutex before changing the
 > request state and clear it after trace processing and result handling,
 > including error exits. Have reconnect defer to an accepted reply,
 > dropping both locks before waiting and rechecking the session and map
 > on retry. If reconnect wins, close the old connection before dropping
 > mdsc->mutex after the in-flight check so an old reply can't pass the
 > generation check.

Done that way in patch 2/2, except that the count is taken in
mds_dispatch() for every session message: snap, lease and quota have
the same gap, and it covers every exit of every handler.  With an
OPEN reply held across a failover, the reply is now applied before
the reconnect and the WARN is gone.

 > Please track the outstanding target reconnect separately from the
 > queued work bit. Set it when scheduling the target, retain it across
 > build failures and have delayed_work() retry while the rank is in
 > up:reconnect regardless of s_nr_caps. Clear it on success or when
 > the target reconnect no longer applies, preserving the open fallback
 > once the rank moves past up:reconnect.

Done in patch 1/2 (NEED_TARGET_RECONNECT); a deferred export's target
that couldn't be opened stays on pending_targets, which delayed_work()
retries too.  With the build failing after EImportStart, the client is
no longer evicted and reconnects within the timeout.

[1] 
https://lore.kernel.org/ceph-devel/20261216-wip-mdsmap-reconnect-fixes-v1-0-5b3f8291a6af@clyso.com/
[2] 
https://lore.kernel.org/ceph-devel/20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com/

Thanks,
Xiubo
