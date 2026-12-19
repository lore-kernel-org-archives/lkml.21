Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672140;
	b=LASRltTeZh8zSUQ03876BvJqG8wY6pj92QASzFut3AQfVdSRgPmJZsVa+MAwpAecrePX
	 BlGpHpWN5B/2V3drKg40Lu2EcgffMhQ8nR0/4nh8hLAhAUJxKzHqB4Z0HOVPLXGPqWeIT
	 NFU5yamZjeFwa8aJwHoN1f9O0dTHUc2POtH6H47F56XriTIXE22eA2QXJh6uBxhbY0V44
	 3KWUDU1iWfulRX7w8ZowsK5Fg3LA2czqKnM6+/2xQ3RtdRvtDs1H9ue43+BaYxmiL1hIJ
	 LoPq8fk8IvPeUscSo9IJmDPxhr57l2YLAiP9bEVEUnF5hx7hfqv42xrTXkpBWqUeuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
	b=WFyVvNp2pjRUJsa+nm9PHoa3xsn30NUemux1wYjM2Eb7si3HAYLQ4/ppzj99EHLXY3Jw
	 EhkIxeOApbZvgZR3DpwmHmCFJ1Xl31YLDKAxedAbjoOC5MBYTkdC53XP2Aq1p/93UZUiy
	 tNSGKex4562iBm9of7Nwvc8FleTh1XIy7kyuU8hl7aUSor7hZMtOX7oV63p5Ui/4H+KSk
	 Oiqt/rt3yHCanVtfmKC/RyJsLxSb+MqgpXOpT8Nyqb8HDW0bCIRn4D9dB5YSYa+5ojU90
	 Rr+jXF/mCkZxYKC2BrZUvsLSoOU4ZH6N1WIelUwm7xcEdtKyx7rxfjX8ch0+hab1ytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D005606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D005606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so25052195e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672138; x=1798276938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=O0Hr2GyQEpHhKRPPve2ddQfCYaBntftPonTLKeJz0klbvDXtPlPtoGbGA0MuV7mkoG
         ASZncNXJjPnSMM44fwILUUK+fzZhaCsFyzzSRXzskRI8NqS2lJoDHrQXxcQrvDNu+gW9
         CkJx5bAnGDQ2esv1VTK+yUne56HmbORFCj3PsK1w50wbOXfQ91ssFO4EaQ8i04ZK0xjK
         zBdUpwJ7xMLrRMxbQws0gs9JK7jNOubDy4jbIKW8jolSKoCIMpzuKlAjuynUyG7PcifG
         79ty0q2wuMXT1xm8/lhP7ieJag3SgaTvLnq6AtQbNCbWI2jEdJA0cGTg0kDl6wMI4kRp
         ifuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672138; x=1798276938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=MWmDx1CTZV6yQiUqfyhTb5joikvDOCTE/SDLQIAPqbEq/nohe5LXd0P0k7heG7JV0q
         KPWGhOiT1cRhMie40VyH+VMrP3XBWZhNHh/8CfONvgaMrigSsbfsqYd7vO0Pks7zCgl9
         KW4EP/EqzhF7W/Vs6aWn3LGJfHzDKqNXTeRbv7B3T5O0gno49w0YuwBwO2HwVsKFAjCT
         zcGtDcE8CyM77e2jgcEAaYOLhfxN7ooROF7JoKD6Hg+e05AOwxvWI+cejGjcX5HXdtC3
         4U5B/0jVNaqBAscoka6IiOBFxP6VzlcwZhDL8nbjO0wPUW2/QhWknNrgTFHp41mSqNBJ
         q/aA==
X-Forwarded-Encrypted: i=1; AL+hErGtPHMMXCHJr39fY+lcITrjCRRw4bhCNK8ee0E1A9/YVIcGN61ysxq14fz39+wUGctLDorTQ+1gzYQYt6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTglYjNZnSOoqnY27ociUF91m+op4jWlQyE6bgd5v2BTmTA5lV
	g6WE1YVQg4RnGAjxyZ0OS0e/8iDOaZlBnTbKqVKJceaw1rl7jYx4/aW70U17/IEhEcQKy76ImMA
	bBejUje+Pgw==
X-Gm-Gg: AZFdTZf7d7hRSM3xNIePNAgIdJiRWFjglq0Tql9+jriY1EPy4ao0Q/Vshx/C6Ku+NcQ
	7Jx+0Y/lIHc6CeQUnPBnbGCLeMBm+zoObEzoRUjeMpLv65q6FAv03s3NYSKY8cPN9VjmBjhRhqu
	FuU0ycha9WF3OeL9RyyAaKuM1BNgOgyu4gUluDak7rPHpfc3QS88CFZPoy3hah9tBu00+8XgcOP
	lKGzJaxrHtzR6g5zAWFesLvrFeAnKSVmUcMG6QvIH8o92yDyHx3COzCyaabwx1y3PbY0eHJd1px
	adcMO8iW46JJ0nSgX+At6UckwBfJvMjAGQiJTvzSrhRPYMeQpqwud4AJNSYaCSmObYCQemnLur1
	9dZh70nj7i4MffZzTdHWEDDnL4TbwGSRZpqUddKtT69bJfAbxjDqoT6LhS87HCO5v/HWrEZfV3H
	vWj2iQI7GwzNYoR0K0is0i5a2sCIfrvCchGwJme4E8feZ3wPf6PzGKil16zolTccXtgq6wSa53p
	0qIjcZyHCOtn6kjIRmEvDvzN1QscjKJLK2eDyxAs1AEybbw3NrKWuv9E9R899FS4U/MLFjXa2xX
	ZzNURUiCvnBRJWnQuz3e3N9yHJ5INOQ3oxSn5rF7wK9toiXU3GFC9qK+MN99zMW702qBkdZUHfn
	R8P6F4eHytzabCzYtTLc6ieY/f/8a6tfzF3OCDuGo4eTLlnNQxitoiBXa+k5DJyV2UucRIuddPN
	jNX5rezcs=
X-Received: by 2002:a05:600c:1990:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bdb24f0a13mr18647725e9.2.1797672138153;
        Sat, 19 Dec 2026 01:22:18 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm3156621a91.4.2026.12.19.01.22.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:22:17 -0800 (PST)
Message-ID: <95be7d01-1676-4903-98ea-070a8ecc12f5@clyso.com>
Date: Sat, 19 Dec 2026 10:22:13 +0100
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
Subject: Re: [PATCH v5 18/51] ceph: drop a reply if its session was torn down
 meanwhile
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On Fri, Dec 18, 2026 at 01:24:52PM +0100, Max Kellermann wrote:
 > +	mutex_lock(&mdsc->mutex);
 > +	if (__verify_registered_session(mdsc, session) < 0)
 > +		err = -EIO;

An unsafe reply can still leave its request registered forever when it
races with the teardown:

1. mds_dispatch() finds the session registered and calls
    handle_reply(), which has not taken mdsc->mutex yet.
2. ceph_mdsc_close_sessions() unregisters the session and runs
    cleanup_session_requests() (patch 39).  The request is not on
    s_unsafe yet, so it only gets r_attempts = 0.
3. handle_reply() takes mdsc->mutex, sets CEPH_MDS_R_GOT_UNSAFE and
    links the request on the dead session's s_unsafe.
4. kick_requests() skips it because of CEPH_MDS_R_GOT_UNSAFE.
5. The check above fails, and the request stays in request_tree.  No
    safe reply can come any more.

I reproduced it with test hooks.  The unsafe reply of a mkdir from
mds0 was held for 6 s at the top of handle_reply().  Meanwhile a
corrupt SPLIT from mds1 fenced the client, and its teardown of the
mds0 session was held for 15 s between cleanup_session_requests() and
kick_requests().  Afterwards the mkdir stays in debugfs "mdsc" as
"(unsafe)", and umount waits the full mount_timeout with hung task
reports.

Since this branch already holds mdsc->mutex, it can unregister the
request as cleanup_session_requests() would have:

	mutex_lock(&mdsc->mutex);
	if (__verify_registered_session(mdsc, session) < 0) {
		err = -EIO;
		/*
		 * The teardown may have been through the unsafe list before
		 * this reply linked the request: no safe reply will come.
		 */
		if (!RB_EMPTY_NODE(&req->r_node)) {
			if (req->r_unsafe_dir)
				mapping_set_error(req->r_unsafe_dir->i_mapping,
						  -EIO);
			__unregister_request(mdsc, req);
		}
	}

With that, the same test leaves no request behind and umount returns
at once.  The async create, reconnect, failover and corrupt reply tests
pass with it.

Thanks
- Xiubo
