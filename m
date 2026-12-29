Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541758;
	b=KpX55ERAqaXrlRh0LL+0PADnt7BYfXmUg8wcX+FYiybeWUw8U18BLnOOSjhkPXXtpO2g
	 UFlg9E0gLIBlv94oQ+uv1A+UpvM4CDy0yzzWJ/So8NkF8ICGI3qphQOpcKGIj9dchymUz
	 yr6bboC+f+iN5eUAohFRkOH8ZO5qPKRMQNqEjPq8y8xUJJfvzE83bAm6cpNSOl/VGtXQ/
	 QcUAbD+jBWWS6C10DDq4/qPOIhVuPMCvsrFX1nZRa5p0DLrgnOcEtae28xGvKmmLeJXr1
	 5VLMYOFapxIAzVKm6VHEsi+vA3kPqUBkmPSAhZOdqCuaIb5VWV0hYZ8Dmppkholn4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
	b=TtUgadEju+8AZAPeegjNxVCoSYoPxBzjMX/rS7r32GFX/XeBB/f/2L9vDFzMa01QSCuH
	 xOtahG36jRFxehSxyQW6f94l7HuDa48fbUwe2CPcfW4+0jomKZoVQ4rg8zYjmseaSwWmO
	 AoQfgiAFx3EZ1BoMG5+It30Gc7MA1WliL903P0lfAO2eKrJmwUgkSOusFWJPswigSMSN8
	 ETGtnLzBZ5HTZm9BoKhE67Cy+P3O5ZEbyVGJy6L6m18qQy4hsdFMzhWCmRC6haNtx6Owz
	 enkgpDmJ0RxcqX/AwcfHKhLVhD8mDGH/+hA+MH7UnoenKFhhmcJhu6+C9iuQ2YXhwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="CicMe3d/";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619DA606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619DA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CicMe3d/
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16f23042fso773419f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541755; x=1799146555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=CicMe3d/vck9srC65mvdtZ4EW5jenBW3V8Sbb3bt71maoIx+XKO45tgpcNog3l2MOW
         3UOmGuhrkO53KX5QAWYDqMYhWj5IZ2KL7zxWuUOMgeC8xAXHSDOjIPvlFznhn5XvyKKM
         jmqxsSJ9v82kCzPv3z0SkuJ/JIxjbmo2iQkUJBWRrPY/JEIRy4thN/+cZgWkqUyNYZbe
         mUZr/cQPXZEqlQK9UBhWX9FSZ0c8A2wCue7ZoRXv4hLrIlvOEklQWRHblk1T7ckWX/3V
         D0DcdGo9MrT5TGM0K3Wff0mTyMD4rWdt+HA+I3RUXGRmqvTvSmgpq850h+sy72mnJosy
         S2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541755; x=1799146555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCV5MnoLSm5UJ183gUPYN8BKkSmT0HCUH/Di1BdCo7I=;
        b=y7vgtrNvfWJxd1KUtBO68qBWep/b8DJeDiSiqsyLwKOdV7pPM+DFe0a1FYctEGbjKc
         7G7DD3yXZJctMEZduM5zPAXka66afV0ZcABtfkliTaW0sVvwqDTibevR+KpFw3aXWEWS
         95I62PLIGYQOvx2jM7vC2OJXF/FNUiHSHZK2tYHKqKBGexJ0JoGaw/lpTBsf0brugmB6
         8u0ggHs84Q7ZaXZ6MYf+mhijVzn8w20gtjTo0LAzmoC70L21bfFmG4ffmXjsJnaYvO+Q
         k061spNfkRvey3z6W+JTPuujSzLKtYyiAJYmkI5/ESXamdb4j4fuA9AkhGdeAQdgocTt
         yj3g==
X-Forwarded-Encrypted: i=1; AL+hErGBht/7aop9J0wXa+dmpenn8+zdiaXWo10V8L6jz0jaZ6bhvRkRx1sIHwvMCvdCELm1u95k+IlWOFIi8Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2d7YBzpP8/Ef4UYGm0D7ZJbwuV5MyAwFI3V4Abzv2djXjztp1
	ghCQ6tkgxjdTruox48MY/4IlLJoTAQOzZsJMb04czmQhyCykIxwpylcVh8Rbc451mbw=
X-Gm-Gg: AZFdTZdRdimggP4qr2ztJeSbFptMyrJhWDTKmQYkZ6WN/1lzcoskXGMgd/G3MI2yEiC
	5MyuX5oi8TKuMzx5dlWw+j/+WfoQHQHbHAgx8ksEmn2GePU1EubR3giBRJl6WSVy/cxIwebgNpk
	eXBJf233xmC0KnsTsvkcnfeg/nqh34vhMXa18kbWRqJ17znHaa/c2m4mRRtTfPEJ4E54EJ71itO
	T4sd56++irYPn3BCFugPA8N+N51WyFScg+qyuXe2YLG2nz4E5a0Y2toUzTaKBOCPSZk3y7PiHKC
	foWbolRMVGZ4RhAubI/Evwk5c+EXAtkVdfXtFpbjb+Ofcbim388jjPoXdy58DoPPVoVfdGK2Bgm
	dgJr+7uYpbsJiJoUXJ2umlLknKR10YOyknXnzK0zCszJuCUpPLHIjzfxoMAiaSYFQVHHv3YLdNm
	Jk8/GKbhwt9aD/vnQV25YNYvP64cdUkhXcA8gQxz4nj6vxu0bAYBo50NumbO/Q2b2o/OCsrt1Qp
	hyNCPDWbq+LEXw1FeWnDmWd1a4DsxjW4JEi1Vv9Y1nxcY6jVDQ3jLSgpfKK61QPSXM0KeFW+6/O
	cP6lIyeoOTMJxmiUWexVDd9TDJClgrQ9c8UnTvg17bGJBDUq0M/1SySt8fNM7te3nr7DiX6fAs4
	8SpEIHeMhS3WPTe35HmSnGk+G1tU30M+Ph8K8DOfyFqORU9+FTBep7aBr5WM2gWS0dK+765NZsO
	C84jg7
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr349622875e9.25.1798541755644;
        Tue, 29 Dec 2026 02:55:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm14985995ad.71.2026.12.29.02.55.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:55:54 -0800 (PST)
Message-ID: <353fc8fa-0e4c-4e16-a91d-a503ba8d3b7c@clyso.com>
Date: Tue, 29 Dec 2026 11:55:50 +0100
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
Subject: Re: [PATCH] ceph: invalidate fscache on writeback failure
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798420715.6B31B8E9.005.4jyJPj6tq8z3jxQ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.  I tested it on top of ceph-client testing
(a4e6d643554f) with KASAN and lockdep.  While the file is open it works in
both places: after a failed write (-ENOSPC from a pool quota, or -ETIMEDOUT
from osd_request_timeout) the local client reads the old data again, the
same as another client.  Without the patch it keeps reading the unwritten
data from the cache.  One case is still open:

On 12/28/26 09:18, Daolong Zhang wrote:
 > @@ -1297,6 +1298,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 >  	if (rc < 0) {
 >  		mapping_set_error(mapping, rc);
 >  		ceph_set_error_write(ci);
 > +		ceph_fscache_invalidate(inode, false);

If the file was closed and the write fails more than 10 seconds later, this
does nothing and the unwritten data still comes back from the cache.

Nothing keeps the cookie in use while the OSD request is in flight: once no
folio is dirty any more, ceph_write_inode() drops the use that was taken when
the folios were dirtied.  10 seconds later fscache commits the object to disk
and the cookie becomes quiescent.  __fscache_invalidate() does not touch the
object in that state, and the next open() finds it valid.

To reproduce, with "-o fsc,osd_request_timeout=15" and a file that already
has a cache object: "ceph osd pause", make sure the client has seen the new
osdmap, overwrite the first 8 pages, close() and let the flusher write them.
/proc/fs/fscache/cookies shows the cookie going from A to - after about 11
seconds, and the write fails after about 20.  Then unpause, open the file
again, drop its page cache with POSIX_FADV_DONTNEED and read it:

   this client     new data in the first 8 pages
   other client    old data

I got this in both runs with your patch.  Taking a use of the cookie around
the invalidation, as ceph_fscache_resize() does, fixed it in both runs:

		ceph_fscache_use_cookie(inode, true);
		ceph_fscache_invalidate(inode, false);
		ceph_fscache_unuse_cookie(inode, true);

I used the same three lines in write_folio_nounlock(), and the cases that
already worked with your patch still pass.  Could you send a v2 with that,
maybe as a small helper in cache.c?

Thanks,
Xiubo
