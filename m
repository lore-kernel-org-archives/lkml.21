Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297850;
	b=4ghnqzWNR+xDkjL/7qyQHuAy0FeL7cCJ2LvzuMpDrcaTd2ZLpAZTq+exYmWkJTgjQJhz
	 RSHFeXkpvLGrhd8L0Xs2RvwTcKyx1RtNAVYXhHF7cP5UXr7Zl0j+Tug/xCygZhqNtaKMH
	 i7ao0mQdnCz8YWauNBjnfcVbOK1S/PyL1N7k+IDtIqE/CilB1IeSViZiXr//c7wNjjEkH
	 RTC/ukqm6GPlBfpC3niVdkfzCV+FuLXN7hv3Anx8g3ZD6RyV6ZUrMxjrYXhg9NLJxfftS
	 Onxr4dkZHvSIg+9fKzDGTsG6USiRUYx2sYwQZZU+2pRBOupKMOIM5QOfnkQat+wECag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
	b=ZOhauJqO8rFUZk2U/e47/VPy2IP5ImIO6qjpAopDwNb2DpACd6bUT82Qq/rE9/MpDonc
	 1WncV6/5uyifUa/OmBjwro6B9Y3KFwnmARLXiBeXALJAAIra5RsV9ymKRY25A2K4Th0Vu
	 EWChufs+zSixi4Zg8/2cMsaiQ6HpeistLA+ZgEYsWsD8q2JQeWOOqz2gBn4eD5D9pMKTV
	 nPJRi2EPwqnOduVbajk2XqkvDaXPD1V0ltFXxwYBKBHbmtNLBqkQXJ4mmZonU+CFmQgn+
	 Au8ErvSXw8e6Zwd7r3Qt+lxFHvqxRIQB8F9Vzb+q32kFiYopR893JL8LG3BDDz4Yj2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14712606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14712606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so46690966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:24:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297848; cv=none;
        d=google.com; s=arc-20260327;
        b=iTi1dlop5fFsD5gJj68O/dQzPBH68ePB7e0SfavY2KMGdzsq/lIQLy4aKjOMKM1sov
         I3Ege8dMzvUxzXmtCi2QsIyMdvP83BrN4DkTA27BNG83PfnN0Ni5ZOGbGoWUqg7dEvG3
         krYwVJtUx3l3MwrDx0Ny+v6ueBmCIyOjfQpBvyagzq1jaMYTfknZrbqxP7zb9HNghkrT
         5CoooEOfLK4PMVXMOTvYq0uXE/gpDr9CxZGyirbIfwxSpL8c67tnRcF0FMj0AYfP1JmL
         yAYXW/jCyJthh8quvKRt9s6ONe6l4BTnxnnO5kVyN+p1OfseEFBrTzoq5lptNdlk+alf
         j7IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        fh=GXPJbNco2tgJxbdFdKYXU9LUzSJeeVA7duqRvRKCQlQ=;
        b=VfOZdxcO6igUErNsE1EnB+d4N3bc+AkvHbu88UadovfcC/CUtnIvTrzovGhWcTs8JT
         6vcIlfcRwQq3bQPqTbFsk4WJF7jx7qM77+1qOo77IENnuBNuPQ/rUSI2KtTKFC6zRf0c
         S58u+KKwKd2DnqtwiT9WaYHIeYVd/Qc39BY/ynyQ6mPQwrnwymhCf+Vvr5Hvu4fyAaFE
         xC5xAOttcTiDprvQ4G4Sqe7ZwnDuajavwtTRnzh7H++FrrGKKPfApflDFrvgrNfyrnE0
         gB96OWYNkrtgM4QZ8gUDsz4MAkHILTEqDV3gDHLSWikreVzFF+7zp6Z9lIxj6UAAvcbK
         v0zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297848; x=1797902648; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=WsbgkkVvUAZb68p96J08SM+5CqIHQbfBSGmdLDEXdi1q1bhjByW9OYPJGo6R2ZMR3O
         pUOQ5WydtjDrS62Bf2ODEX5Mobjy5vD/S0NhELqhUyN5W/LdzQI3kAvbHWgk9dbjtABE
         6sSuRF6/6AQrcYI9Ehr0vJf602srt2WOWeHfO7Njt5PAgXQIy4ioAzsVkBVfMrw3JwXZ
         yc/mzZJA3tv48+aeeIPUeaL2euAaFl+RLxtREjO7Yxn2HhcM6CaIQBYBa5d/C8eYGYRN
         SwH4jqWGS7z8SFLjg6VIJ4FXV0GptgT2UYv+BrIdPPy3U7F9ysCuheiZAuFjkBIMYdwo
         0xMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297848; x=1797902648;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=aTJ+rYU37GPFIVYlqRCM6UtHQo/y9zikxOUMBd0bXtRRDss5Oz6YCNHzUVEtvkvD+6
         H+k6cT00ScYc7xhRiik9a+EueABeONL243DgDECNi9iE7fP7UARt7KDycv6c+wmkoXsV
         WmTXMLGgDwWY8V9r7BMc1NgDj5TqFq3YrE34LchU6bCE5bC93KGE79IlHTjp+ucCZgxI
         8jb2/gHbqGc8ACHHprp0gKwMAtyw6KtfQ9Y4HJW70upzCmYxVQ3b8q65otNCPyHcRQBM
         EPa9wVoiXYavccZ9H2JV4rhq6XVQhw4w+yTnkGpq5eiG6Ar3f9RajZPH4DLZ29jSLD99
         /j4Q==
X-Forwarded-Encrypted: i=1; AL+hErHx4utJtNso+GTnGESr7VSQNgWJLkg1iUXLFSci7NHaWMLTs21yuEXkQDNwZQq9MlG7QRsDEEJn2F+HZak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEznqYOoouiZkBIV+usSJ1AL7d84xBPHQVGvKzBPCztqLskkURl
	+wbnY1MYWsB/gau0O+udagLA9TbLmqdFYQo8xrKRRzzgSPbU9VWDc8UFrTgdcknA4Haa3NmcbId
	bp00Oxhd/0cFLPx/z0raqrzTSc5Tdmp/IWFPczHKA/Q==
X-Gm-Gg: AZFdTZf/3IUy8qItGh5LAVVmO4NE8BNHebjUZ3Gw+SCZ0E8mlvmMb9ZlW50L2fBrHT/
	zjduf/RoMCa7txsY1uDgs/7IgShCHC9Rd1oPghBz086k6Lr8aMtxlfFlxRUA+CFn12gnlMx6ydZ
	0/OnoM8OAGz41++B3JgAzkzMEk9Y0eNPJ6yE/bVHPucRs3pdqhM/9xr0dGxcCMo7zUSTp4z8D7m
	x3eEbMPnJbkBs5Z2IBL/3D9PJ86eIFx4WBxVRB74Fa0MJfmQaym+KKOx/bbVQnpCGzrnKBEpTyR
	NZklJAD6s/rJ54suqSoAD5CurOd2o+Ka5ru6/rd/QuTUeCCmyDzr01VOnOEFwqKnwrCABE3k2gJ
	2fKdnFoPAxiy+WOUGTLl+ZVoCPl08MiH1KFslgijAdac5kwyZ5VeZdAj79bvK2MPE7Cyk9cbVtQ
	LZx2QhILVbzfTvRp2i1XwcRxPGB+4=
X-Received: by 2002:a17:907:3da2:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c564b35bcacmr54198166b.48.1797297848538; Mon, 14 Dec 2026
 17:24:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
 <20261210192834.3124437-1-amarkuze@redhat.com>
In-Reply-To: <20261210192834.3124437-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:23:57 +0100
X-Gm-Features: Aa3M54phWEl-4Xmmeo1i0BeJUyZvc4YCCayn2SHx8dVUdLIQn4aWT08z8EjJPRY
Message-ID: <CAOJNxRJL3aqBRyjMcqQa=43=P2D5Fkn7RjhQ+sBX4pb=UHj7XQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the review.  All three points reproduced here (KASAN
kernel, two active MDSs, a delay injected into the handler); v2
fixes them.

> The new CLOSED fallback in handle_cap_export() drops the source cap as
> if the export had no peer. If that's the auth cap, the inode can
> still have dirty metadata but no cap to flush it. fsync() can then
> return success without flushing those changes. Please preserve dirty
> and flushing metadata across the handoff, or report a writeback error
> if any of it must be discarded.

Right: with a dirty chmod and the target session evicted, v1 lost the
chmod, fsync() returned 0 and the umount spun forever.  Retrying with
a new session doesn't work (the MDS-side cap went away with the old
session; fsync() hung), so v2 purges the cap like remove_session_caps()
does: the dirty state is dropped with a writeback error, fdatasync()
returns -EIO and cap flush waiters are woken.

fsync() still returned 0 there, because ceph_fsync() overwrites the
already consumed wb_err result with ceph_wait_on_async_create()'s.
That is an existing bug, independent of this series.

> Closing the connection doesn't drain an import already in progress.
> Please prevent it from attaching a cap after the final removal pass.

Right, an IMPORT or a LOOKUP reply waiting for s_mutex attached a cap
to the dead session in v1 (KASAN use-after-free).  v2 marks the
session CLOSED before the removal pass, and ceph_handle_caps(),
handle_reply(), handle_session() and handle_cap_export() check for it
once they hold s_mutex.  The same tests are clean now.

> The map handler also needs to hold its session reference through its
> last use and recheck that the session is still registered and not
> CLOSED before moving it to RESTARTING.

Right, a reset in that window got a closed, unregistered session moved
to RESTARTING.  Fixed in a separate patch, since the early put predates
the reset code.  I couldn't make the use-after-free itself show.

The original stress test (15 minutes of resets, failovers and fsstress)
is clean as well.

Thanks,
Xiubo
