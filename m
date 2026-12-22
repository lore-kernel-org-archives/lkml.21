Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935906;
	b=VGGs3GgUAXU3vQaI7inUYVz49ensbqSzgCxkHVPbmeV9gZ9hDWBBmAl1SZvQVhNQHUdZ
	 Yxu5Np9mFhRhpeAuKXuHYKktIU5aQJ3+oGDQKif/jr1ssiyX4z48CkEQZoLooWRGGYYg0
	 DuiXSa9ebU9C9ZwMV4GsRNPZjY49/MKiTJtaiC2+SooqSOjQMtmmG9i17M3KuLTYzrfua
	 j/Sp4wfA15DeQpb05BRLtH2aNldiZj4ZVQ92xs9K2NK2FFKY9GPcgUNQ3XnZ5NqT+1Foa
	 olFJ2AcmHPJN0VQWp6HCl7IrwD9/m8eDHQR12RP/FLvL3AEcdRcsVDkBN8APbuG4dJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
	b=MrFh8ePD+FnMzazAAvJSZtlSsDcC/hdu7+sO6F7eSsfH9UVZMuJ2z+9nmc3AU8S6sAzb
	 EOZ6Dp8zyuwrnY1dA8w5M8KC6/3jjozsjtYJSWhwCjrOhaZ4dPEX2cyae2XJvmt3Bxjwx
	 AeRS8+RfYBfWa6x3qwV9UMx5mtYINgSpQbAvKqkqWL3BKHYIfShN6aENgVBBVVioE+U+5
	 tWLJxIAxGl+wtNgglGelMhI979zcbkIcFpZF/I2avhs4UQ/jCaVdsyPgnX6t0PYsDADqG
	 chb4JYLBuag9Xy5lRV585ztwHLEqKzYbcPHbyOY2JCkkMOfQT8xJVyGGxYg7zpP/cTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7p8ci5I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D8606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97D8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7p8ci5I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso5816355e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797935904; x=1798540704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
        b=h7p8ci5IMlTOxGgjOF9btsfNPDzoAhXmLcwQT/qKtDH44JOCn7fTEfkyH1zwwomIFC
         O/cSf3S7W+TtBx2fwHWv8h90dKo1T9fn+D/279sJb46bq4paprcZgmZbpP8+7qrpUIhS
         0wq4brBj2ZCkGc8r3QEuO7wi2Bmwu0Zbf+GfyIFQSRUA+oIq46ePoLgWbaXiwQ9klbLM
         cbL14eAMkwdfTxFN+hLYx1PC3lpxtUc9J2lgzycfakuSQOqNqhIu+UJJ8ZjSlztLCQgi
         KyQX8+urEYTncadphhXn944ry1+L1oAbRkRT0fSY5DkpsApxgdJxYtWMde7R9OcYzb9M
         /rlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935904; x=1798540704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
        b=E2/E6YTIVZF6mf/HirMwVORc666wlyM+tMSTI0JbMxhi53+uJ2eP2rZIS/koM6X9PM
         e95Z1EJgXzGpDxe7DI8PeQE+MrfwWuE5Hp2iz6e+F7RPif8FFW46lUfxBAUjxM+Wdkl0
         Py35x+7RE2d6OPLbrp9X75XHgXmG5oY90pvhjM71qqgGuo0sl8mEtOBou38fF5Niqhd9
         9KPFCPADflXqfL7RHBUZra5M2G91vJ69dquS8Lw3IvelTVbNDcO+nIUTmXfAPb/nQA4z
         D5I1epfTRoQGy0fUDBmOhH0+5qVbMORMl/90jBG1KUlZluKVc9chOegbPjbpVANNRg7L
         0Htg==
X-Forwarded-Encrypted: i=1; AL+hErHT1Xp68fcUrKHRuA12n3N3G39Ooq+Z5wYWbIOzacjN+7D3DO5ggGFdTCDfr3UmqIKHNC5y+pYox9s1ka4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTt7x2yIXTeaV1GYdHyxd9XoYykDs+k4aCawG2rme1p/BEK8kC
	Sik579QDIHpNi8uF8/ZxDbcGEhQBbf9kN4ElqhjruCA0/3M3dvEjRNH1UEO3XA0xcmc=
X-Gm-Gg: AZFdTZdWuIWENeWAmmy6Wip4S4tsVIoEm5tKnd12l58+FyBzY2LeW5tsFN9IIImXv65
	oWSmw7rBfEeKZW4IvxK7QoqH7t5Qnug9Xg3R/+1JMlFE5sG0s/VVYw33OtPluPBSLKQYUXzhDdO
	Xu8BW+OYcnpgc3CNa6ytlgrySJzgIqD66Z0/YR7C27c3iDftCFZ4WLWYAVczsApj1N6Gl/C9oXk
	Qv4THE0nygRJFPhR7B+V8FbtyFRWrT4qP9PBUxTQecWuNBP3Xun1LCh6Cyeka8Hto561IWnM7E9
	YCebHOQ9kUbhHHHMis3YAzoFF+sQ0/uImHgtPUOSiqEzBuAzSO1wUxFGqtyOjLRVOyQ8SJJAC2C
	GIU4+Z2kD/gNTIEEG4EkuB8TlwviZfNl/19cD2jCpMA4fM83EF1ni7OMKVK2Bcv1kLtEQ5H4nYP
	KbQ3Z2lyamqHRQJH1vgaFHKTkyIihTdKXR2SH49giPWAbZPwfMO+h9/xMucufUWMjYfDO4bwjj0
	RgrDqdUz8p4WeN3Be7Z+wpmkiSn1+i0c+hFvQRuGCHluyluirCrRt7u5JMhkDrXo8zXjHIoSrKz
	PG/pb1uLKA+QNA5yIGVJt+Hh5DVYEHiMjtTUis98Djy1YzKxS7HB5vGyVClvWz6uZ4r+jEKuwIw
	osm/OMo4LsWxPHl/+KyJfpChz+Kt1DuCDvfZurzAmuU/y+WWYxRkp6unLobw1QLtQRuKF1bWCR2
	jy3L2th60=
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr28552655e9.31.1797935903789;
        Tue, 22 Dec 2026 02:38:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm8220576a12.22.2026.12.22.02.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:22 -0800 (PST)
Message-ID: <96c06627-c15f-4b0c-b90f-3b33c27ec059@clyso.com>
Date: Tue, 22 Dec 2026 11:38:18 +0100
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
Subject: Re: [PATCH v6 30/64] ceph: don't add caps to sessions whose caps were
 removed
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-31-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-31-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max

On Mon, Dec 21, 2026 at 08:51:35AM +0100, Max Kellermann wrote:
 > +	replaced = !ceph_mdsc_session_registered(mdsc, tsession);
[...]
 > +	/* unregistered: try its replacement */
 > +	if (replaced)
 > +		goto open_target;

In handle_cap_export(), retrying with the replacement session leaves
the inode with a cap that the target MDS doesn't have.  The cap id in
the EXPORT belongs to the old session; when the MDS evicted that
session, it dropped the cap with it.  The placeholder is then the auth
cap, the dirty caps are flushed through it, and
Locker::handle_client_caps() on the MDS drops a flush for which it finds
no cap without sending an ack.

I reproduced it with test hooks: a file with dirty Fw is exported from
mds2 to mds0, the IMPORT from mds0 is dropped, and handle_cap_export()
is held for 15 s after it opened the target session, while mds0 evicts
the client.  v6 then takes the "replaced" branch and adds the
placeholder to the new session.  syncfs() never returns:

   still waiting for cap flushes through 3:
     30000000001.fffffffffffffffe Fw tid=3 last_ack=2 wake=1

The bug the patch fixes is real: in the same window the base kernel
hits a KASAN use-after-free in __cap_is_valid(), followed by a soft
lockup.

I removed the "replaced" branch, so that this case is handled like the
rejected one (target = -1).  With that, syncfs() fails with EIO in the
same test instead of hanging, and umount returns at once.  The tests
for a refused placeholder, a failed placeholder allocation, a forced
umount during an EXPORT and an MDS failover give the same results as
with v6.

Thanks
- Xiubo
