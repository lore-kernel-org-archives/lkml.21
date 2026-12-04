Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376628;
	b=HbkYBEHzZbxFUGDeiQw0Y1i/8sJy/w3S7yv+sjRGUfwAY7ptXPI0CjpjC1Xg0bOyhWIa
	 CyuWImyBu947wd2w23fZ4IgP0CxX/SHNO2qa3OIqhcPVVj4eiowzf/mF8Bz5nANdQGb7p
	 AGhlxOpO345CoPZmX+G5vCaX4YrTFtfD5KFLbIVlU+ov58PcvlZqRFXTEB52+kETu1kIs
	 fAF7ADSjenPVxpZ6umJqRh2YLJJcQ4u35F6mDvu65RuJE7/kso6CEERzc/AAprkSeDYqF
	 QlACCXcJnKrtZhSTIKwSGtMTeif+4loqcMiU+IR7OEnA7V5qkm6u1wrqYHb7uHHcR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376628;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
	b=XTZlFKaQ68vqI6QyLMZ4DF0xbujH/ceosVggCU3KpMsZJw1nTwEBt11um7XQa48Cvy8U
	 PvvPoUV9jVTGFgD+u1CX+Rkkg/iPEbTBiTRoMC/E0+AStN+Zi7q0E891XRzlEPNUh5iie
	 SPrebslXNCYP1rWUv0D3Vk/284hy2lo8UbR9A8viw21y3i5G1Othzl4OP5osPDo8nICj7
	 MUEvmItcIoQvnp31xXrNLXA7ZSQEYV10ZzOFJMroZOiRAnwLpVxQOObM9ogg/JrOhAwMz
	 l9603jZgdEVFsqlcSrXaQPZt5ewnnrtQgd+Gi0WJ7i1R185cqbvQXi0h+Bp03OF7e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JDsLaWOr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JAM+dN10;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF162606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF162606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JDsLaWOr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JAM+dN10
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796376627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
	b=JDsLaWOrno5X02TJmTu2h5c8FMA4lf+GqzfdxmT6KJA9pTyr4jt8ZvJvZyUY+szXNszLKo
	eaOj3oFBAI8TAnYbAG+90EvFdmadKzzAqAqasSHML53QkWWkEuvyYN4oMLaGPIbNY0Rdgs
	vMbC/ytJNv7HJmrc6KYlkLYusQFZnzU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-523-6-XjPt4TPaak9wpL932bSg-1; Fri, 4 Dec 2026 09:30:25 +0000
X-MC-Unique: 6-XjPt4TPaak9wpL932bSg-1
X-Mimecast-MFC-AGG-ID: 6-XjPt4TPaak9wpL932bSg_1796376624
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49d70f45b22so535499f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796376624; x=1796981424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
        b=JAM+dN10Lp+lhBA+P0G5Asw9pbkBO32QC3F1GLtOz71URYSwu+vj0ej263FK4AlWCV
         7SpqM59RonWELAjaNYAvTFsnWpV+LJJAjcfkA01fw//W8VnGGjH6YA2hEAaHnyUdcq56
         w6NyR9Yba+1K7z4AwF1I/nzPI/Zkx5xq9RbKzRKoHj3nWAK1WM2uDPZEe2VN5MAW3R9Y
         LUk9anPtGt4JQ9i1Fgw2rVkNM6k/mW72fLwHFQe6zrrrgZoAFFs2nqIJiRvOalG8/BLb
         9fcX+/7n34/U5Dvh6MaqHVRWqwskzykuxmqKDfMH0UN9QfNMamp2mCsShY8hLmhnK65W
         V+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376624; x=1796981424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
        b=yXCwq8tzwux/eIm/1N8ibxrq10GvuxyOBWU7Jk/tLIuiGrj6JwToGJYuelJmWMChjx
         PlU2XGr3pB4aVnP4gw/+E7jCqPBFWHIpnbbiksnkpFg7r4g+Q+59jRxkd00uwKtuoZq2
         WaYoI/tHdVoTby6Pqu05F6BPwJjG/KaKs2mP1Yr+kconrlUQIIFrvHQeLDRd4VisCAn/
         wMYlvAOzf1wKsZpnpLxPebB6v5sPXzR4LMHjdohf5UeJSb9wqzZN13nvY7aTYiFFlJG1
         t22OkPORo7E/xdt6Teo1yeLR9VGml+nnF5Sw2Wp0wZpFa6+h6N/cGQLImzmmyMJ1Kv7o
         3dVA==
X-Gm-Message-State: APuU4Z/WDhL5BOm7fWSMrVSNiKP43mnqYNEy056V0qiDwlCn0Eknlym5
	HRQ+GJzmWeoJocMERZ4SdsrmxW0cR0zKTLGplffRgEf/sFisnLBb27QSaWr4K8swlQC5+bH81kj
	ih085cME9JHTbodS6qY8U1KgbZeFiUUvYDjSJkNRHoOhHv2dmrY0XCJ3dphIuig9jXA==
X-Gm-Gg: AZFdTZc0g22xvDVbA1eaUsA+GYbTsWFpwWkbkUvNLlsrCHtPg78Rbo9S+bnTACR+Rik
	eNsH+mkcffIyL9KsTF0+AIUEzIMhSnuGw1KExouRHT15Gq0lhfUF/e4G6qS8PKBLXwbFFePfYYs
	p4qIN5tbxrc5DEKED0Ik6BtXl+Cu3qveZCpVmnmgSUfB2/7ZS+th1Qsm3rhslg9rcqOxmvc+6cH
	HpgJ1v6TlUqfMp5LJBGaZzgwizgr/0qfIEwL0JaUmvL/+EE6ULeiPDHxdv8m/hy/xXWF2LlpYDq
	9VjqCNRHrTJPHclL+VshPtDlk2alcoEPF4ETZGHFkA+4CfR3TLLqXmZYRTIMOCFZyJhE8AZcLWD
	DSX3r8bTNrvJuE8+oaKTzNuZUVAM=
X-Received: by 2002:adf:e403:0:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4d1ea1d5a47mr1921087f8f.27.1796376623668;
        Fri, 04 Dec 2026 01:30:23 -0800 (PST)
X-Received: by 2002:adf:e403:0:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4d1ea1d5a47mr1921035f8f.27.1796376623091;
        Fri, 04 Dec 2026 01:30:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm3978987f8f.13.2026.12.04.01.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:30:22 -0800 (PST)
Date: Fri, 4 Dec 2026 04:30:19 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261204042919-mutt-send-email-mst@kernel.org>
References: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
 <20261204024719-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261204024719-mutt-send-email-mst@kernel.org>

On Fri, Dec 04, 2026 at 02:55:00AM -0500, Michael S. Tsirkin wrote:
> On Fri, Dec 04, 2026 at 03:56:28AM +0000, Alexei Starovoitov wrote:
> > On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
> > >
> > > I think I will just have to carry an out of tree patch for now.  It's a
> > > bit of a hassle but hey.
> > 
> > With that attitude don't bother sending any more bpf patches.
> > 
> 
> Apologies if I caused offence, and thank you for the suggestions
> at optimizing the monitoring program. I intend to forward them
> to the vendor.
> 
> I merely meant that until that program is optimized, and given a kernel
> change does not appear to be of a general interest, installing an out of
> tree patch or living with bad battery life on this laptop seem to be the
> only two options left.

... unless I'm fine with records being lost periodically.

And needless to say, should you have other suggestions, I'm all ears.

Thanks,
-- 
MST
