Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559260;
	b=M4JQj8SqPYXAKavbo2Bwg6i6vNHHgZGRTrrdIRaE7RmGkkS2ttgpCsoTEMswEtqx7j2c
	 gxWH383nyAnqn9ZeJLcE9R0ABXmOFLUQUyq6gnogyC7jGVavlAapujdegbK/xdKC8tnz7
	 v2NZp2vBiPT+um8BIpwYw7XPLmaV2YGmm2Gjs+Hs4ZmKoG2guuIas3v6EznssknnI+pF/
	 GfqJP3LBSVWm6XvToXX+6ByUe3sWmJ7LopY+/l78AmtJccArPDqT0zrVJIVAFuek/aFdl
	 B0x4DqinEwRa+ieCBuT8kj/1IcRgemgqEZE/DDEpY4oAPRZLdeub34BZ3Uktg/XDhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
	b=EPJI3GnF+J1iI5BSi5h9ARIa8r7rrvaJ7ZUQMYwMlLEY1q+mOOGfR6PhInXBAktu8MUu
	 qWI48j4A8cH7RRJnourq7/qrFOg3wSE3+5vvblA+WvxzK+Sq6ICAT9wjeh7B9i6FzgNHX
	 gEzKpEE99kJO5cvaHuZ7dDbfUZ9LVQTOTSdvf3ohsSKBt55/5Ie8Nh+/cL2tWBwv3eUw9
	 RrtSxR4o/v4Y+ubheSzMH4gjGDDrlMryOjSVfDNaYB4LZpEC5zsoj9lbT0LwEr2hs9iw9
	 vuFEtGdUv6WgoVIli82IaMQ5sjjVVb+nrXC6/9FYDK/7sM2rivc90JmSY9I7oCq4UOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B253606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B253606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1299005e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559258; x=1798164058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=eFpMqSIlm9YCCXvgqpPKh+LyCWVG1UouDZKwqGU5NyhsV6QLmIBRwZOeAkrpdFxpc7
         8Dyr6ChJlRdIPa8fOTDiuB7fddPxaGoTinIC5kjzJ8CFipT8Nw39IvPbB3JjQ64Z1iXO
         WMZyaqgmB8+i8dZ8IsZgA3V6iLh9DIPFe1mMTMM5pdMYCGQPMZKKK6ljzBeRnWkYZaWh
         XG242mRuY4AodbJtLoj02uNITEzsAR+Y2+e08q/Q34pvK15d3LzU3eHje/Y1oLmSzRMb
         dOLFhAlpH1+667hv/CYFd70EFQkd0olkqeuNunvhFXGEsVeoZoTjVaF1JBWGc5xGblqn
         kwJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559258; x=1798164058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=I+6bwK7xcjw4zR6wBiVooidRtPcexFFHV/uV2RMdZb7h3b+s/ZDRWsKv1bfTer073/
         4/8IVgFlbOZ64BaL1YNkwkBJEQETDW7qLiGnDsvfyxtIdDg2zo5IzW4uAf5a0kCPicuM
         NL6AbfTTxAk53fM7y2SBHQj/9MIbH3WfVzdNQfaMryrQTpdv1klaj9w/C2Wyab0S1oir
         QR1IZZR5Skrk4bX+wfjxgP5H8vArIsFwL9mJ+/rBaK7ztprbIcF1ePquKU1+IU3BkUTk
         K9yM+Prlkvs+E9QbdGrQTomhU8DuwEdw466OlOtI+qAgFmttDskkbPqfp5cGCTiGCQTZ
         SZag==
X-Forwarded-Encrypted: i=1; AL+hErG2iYpRj3s/NRBl+RSsvoCO3Pvy9z4my7a4cRJ/Bwmq/0NDzcovpcDS3aQ4lDcTNc0paDogKGsUq0QrF4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3CLOFReD5bgKhiVWwDl1u/rvMuoUIo3hF5RxZCrpBzd2HS7a3
	olA8PN0HTa1u8DARZFGB9ejbfnOF2f9AXir3H1ibJIHTdLvsrNMTF3v2ecwxzH2WQVk=
X-Gm-Gg: AZFdTZehRfZLcIQEpOlys3DzHuIORpoL6Af+uDfoH5Mj1nNGrZbFZeKqJLcEsxCcriL
	FUqIcOAdaXXTX6TkA8zYHDPoM/TnkevlOBPYo7Wo22P+fxrXCr+rqkkXw+r24OCUrGWtBwJsUXQ
	CDpCOEgiwfL0ZnPw0Ih9cBtg13AtTb4OHouehXSm9aYu5cBjB2V3a6y8crxw+JVzgdhIWf3kvxD
	aKFzn9u9p0E1h594Hs+e19IMY81xMZeF6F6IV/WP/M7eBYnEWcsUWvH+bg9kRiRc1JVr4RVIGYB
	BVQTsm9OV4h/QNL3sMuOa+yHq0aEeUsq8YTxzapfKOcBAcXN9vu1nOxQhH8dRhr3QC9Mx1VkMCf
	6zS5rGi5Y9RgyS9KPjXmrjqS4lvs1t/l/hrO1yLQz3bdfoeEve2MV26QYcy9CyVB8s2LQA6lRbR
	z2Mzmhv036a3AXSyj2edM2+vDyOedf21E8pFYVFH8sE5oM22ljS21CpWLkKdkbCSn7fYBtd1pu0
	nJNXy9qU7pWZmRYTip8DEyM3uE08FXQXvzxqKnNBamrxKKvvQS0FFEDhjLIrGnHdrGJhzCvBmgQ
	nLPuk/Pkge0TBg1IJVpI9z+FVgJS/d3U2wQBv2deHvy7g4llzaaY1HjI79NpAKU2NBHx/xSctqF
	aHY1a00ZpBfQS9hMteSrxDXU7FEix0ddvqudMEd66yYQFUmNS4fx9tTKOPwbFL7z4n3iu3zNNLS
	COXSMP30g=
X-Received: by 2002:a05:600c:8b33:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bd99c90111mr95744295e9.7.1797559257716;
        Thu, 17 Dec 2026 18:00:57 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm85318455ad.39.2026.12.17.18.00.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:56 -0800 (PST)
Message-ID: <672d18dc-20b3-4137-a296-f728bac03a71@clyso.com>
Date: Fri, 18 Dec 2026 03:00:51 +0100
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
Subject: Re: [PATCH 20/25] libceph: support one-shot requests to a given shard
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:03PM +0000, Alex Ainscow wrote:
 >  			t->osd = acting.osds[pos];
 >  			t->used_replica = pos > 0;
 > +		} else if (t->flags & CEPH_OSD_FLAG_FORCE_OSD) {

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 172b962d2b58 ("libceph: don't assume the primary leads the acting
set for replica reads"), which changed the context line to

			t->used_replica = t->osd != acting.primary;

The conflict is mechanical; to test the series I kept that line and
added your FORCE_OSD branch after it.  Please rebase this patch onto
testing for the next version.

Thanks,
Xiubo
