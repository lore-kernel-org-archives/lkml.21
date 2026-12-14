Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255880;
	b=fnxwZD96YMRO0sIY2uw+9hPXVRhX5OjkkBSiIRte0snab4LUMyZuE2g7zz2pcm3vml87
	 gZJb7UJxNe7+DdiJQsaOQaVlWXxinLIpP8K6fg/+YqoGYNXSVR/1iQ8tgirfM4aB0PwSW
	 sv/WMSNSXq4ps3a0RfqtdtRhk4NWHPmdNnD2clPQsjCGDIQmh8MH/wK6iJFJ/ST8qaq+m
	 P0lOL7EMdbWvGaAAZAoKHspOQ9PBpTBvx8fiaR4S3vIxGGyExlyqZy7oT70UCIJLy/Zix
	 JQluqXw8pepvf213fAe+phPzLE/8y36TsHEmSFbdfhGSBmOo5v8UYgQX1hUrMULOq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
	b=xYb5M4hl+QWROv9Gu8JJ94WbenWm11H8+O1XvZ75l/o0DiSgOFVLQ42UEUmp+Cr43X4l
	 cbDBBhKAzR52qvT6c1O45L1wJ9L3cMb4F1Jk1+Nny+iGUDxfv0T98FMqt9Kbsw2TiXmAj
	 8JQva+AEWpqTwkboY0QHuUX70GNAm7yYkWV4dJezJAy8KYnEd2vOojpin9baA5yU8cnPu
	 9wqBFdh5o6O8475QtBODdC6KVcuNXpa/SZyRWj/m/QU7h4eQ+Bx7ZQOwcCjjsceZF8jAb
	 2igpAf8h3R619ZAZcynOcgP7zPloGlxI4muQFo+jKwUNmjVwS9eeBEn36aWuUD4eU6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Aqla43Xh;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26D0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Aqla43Xh
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2468565f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797255878; x=1797860678; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
        b=Aqla43XhgBKoWvE0kzEFM4ITTo/DFDYSnLaLDKGxCQNRbZ9j54SONwNb5J2lE8zYwl
         GZHtBKo+D5hulVbZ9MtJ8giwReZe9LTx6a3anclFfe1+e7H5EXDDjRLnAD763s9yHytY
         G+awY2sYx6vvtXkQvdIVxyvRhcibRuBpb+cezTSAMjGzNnj15jQbaHVa6s5QpI+F1VXi
         CI9xvFmVvNx/khVnFdnd24YMgMPoLhFWbJINXWK5hluLmnMnVJ9gTU8V9EHj0IObaAFC
         IYB4AQ/HbuQDpUpY3hIfj0v237xShKl9A3hej3GcvZzdAQG1NwIFtr9rfDlMXr+qLfZa
         qpLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255878; x=1797860678;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
        b=QmYt6PkQ+Jj+9XAf7OvN81bVsdlsbOGsAkxV1bJisVEw/celTaAh0Ilnvt1aSsiVBp
         c23X4f7FnKIc+s6R0ueK6XCNEFRNWANlColCbWlKhynwu6s0DLetGyvhu7kDKcY4Rp/G
         E9zsdBqDcKG6GmVwLqkvA/JmMXwc7rKFCFYNWjxo/Rg35Skxm0k8C2Iv1sWz3U13xlXS
         xzSIlC/dn7V02vYFtIJNkfR1KmtVXYGZqLfgptwhWeNsQfR9wi0i3sv4Aszk9/5YqHMG
         SBgHwzpvWF9aV04Cgy7YoduQFtysPB4oQ6gIJie/6cyLf6eT9A5hd+U7HtdpTyeH9vuc
         Irfw==
X-Forwarded-Encrypted: i=1; AL+hErHA+gsKVYySnLUQSLF0UjxUa/iLex+ygQScCTrN1cRoYCD1MXP//HDl8ahssB+ScVMry8xTWnZsctKuGMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTgnyc9URC9UqHwKvvUrCup3DLU+FPtK6YFWLqCMj9dh1rZGcm
	FnTydfpPKLB/OXYk1Nuvm8XBhU/J+2W6wAXbdlkgJ/FellgMQvCCp2Vv2MAE8Ts3G2U=
X-Gm-Gg: AZFdTZfLnyVnBXDCnsZ9ptpeH9n2L6kUnjFjJCMpa84j6FZb3IEHUPeHgsqgulPTEVa
	OVH1nTollksssKesSirF2w8w1GEH2frHHwZnfWrJVCjC/8DAe6UTT4wb4oBUh8a2t79HJBpFVT9
	ge9FWjCQy02528Ottr+2geRqI9TPpEdmx26qR+48y9k4CSzVTktooaSxvs2QRZCnxU9wTiX/1be
	EKkctjE9uF+P1jupnjti1Y46PNEqb1L3bqaaDPJM8wf29Oktc4edNfJEXU6QE/CueWUoRI83TXY
	bwsNlm7yb7STnGLmsjPKeOWEfiwHbylWNsuh9GuTGXnEJRzAIbl/vlAPD8i7TFvStl4xroaMm2w
	71bDAu6KZDHYMu3885hwVoIpc5PPGQ5cob15HmNNS5Qu2kqcChfh032ByJQpMWed/CXnlfpbepj
	YklTES17KZFlon0YMbWBLfNR2En/KmyC/G/0afgZFlii/zD9GvvvcrpFKincUi5oV9IZB4epbhM
	GfCOYvj7XDeX105Kup9crMrk5nEZmzUtKmZdos8FFmnCYkRjR9kcPj43cHQxN+GJZcOFq0UMSxd
	nCiThQ25lABpRD7/236ZGExRArmDuHge1mrxRenkuDM=
X-Received: by 2002:a05:6000:290d:b0:4a4:b2c8:c969 with SMTP id ffacd0b85a97d-4e4e68ace96mr11846757f8f.20.1797255878248;
        Mon, 14 Dec 2026 05:44:38 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm10171373f8f.42.2026.12.14.05.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:44:37 -0800 (PST)
Date: Mon, 14 Dec 2026 14:44:36 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <ax_yxH0tAFwO0UTh@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
 <axBrH2pLIMsyra5e@tiehlicka>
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
In-Reply-To: <axBrH2pLIMsyra5e@tiehlicka>

On Wed 02-12-26 20:01:53, Michal Hocko wrote:
> On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> > On 12/2/26 10:53, Michal Hocko wrote:
> > > Hi David,
> > > these are assorted oom related fixes. There is nothing super critical in
> > > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > > feature) situations so I've marked it for stable explicitly.
> > > All these are based on Chris Mason's reports so thanks for those!
> > 
> > Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> > stuff that you could take through the memcg tree?
> 
> I am fine both ways. If we should wait for the next release cycle then
> take patch 1 at least. That one doesn't have any dependencies so it can
> go through either your or Andrew's tree.

I believe the series has stabilized after some back and forth. I will
sit on this some more and as nothing is really urgent I will route this
in through oom branch in the memcg tree and will send PR to David later
on.

Any further review is highly appreciated.

Thanks!
-- 
Michal Hocko
SUSE Labs
