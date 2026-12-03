Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281721;
	b=qsG4shPkQ08qvR0nbdl4ylN0GU3cPGc27pMImiQlBA3qBilU5e+vxEp9N3r75R/N43o7
	 PowrOHqRqD7Lb/3RsJ5bmPTDubcbK7vDTrpIRToq+ZL1SDryb5CSo+zLMgc45zUdyh7SR
	 fb8bPc720EQ8/UDWhSJe1bIvHHqpBcsqs2XIpJ4XV7jAomSqAfENei3uUDa2JBDUbzxjr
	 QrmkGS9y+3a3WoxxW7TGU1pvE5usUTDIhjg3zt5naK6NyyM0mqx28BCnH5lfYw1rQ8kY/
	 oH0HIhLBOILe7e4oIza8RBHzcJBGAfLKUYeC72q3Tt+Z2cTgR8UZnk34JUjm9fVwTZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
	b=n9t2yd5xcP3U3hdzpET3tO6AZHxHh/z5XTi2/bpH0UeMn6CkkCxI2EZ9aib98x77z5qG
	 Y6rPV1HDgWAER1lHNnxS/p1tL8dK2tFW3RWG4de7gPp4GifHnsioPGusPfd36Bai0s/Qp
	 bwbMHuymPPAkxg4Qc4gghSINyJ+m+odSRvcXqD26kUYog22DIkO+VHO64OkJyfRXe3v4/
	 fdU2caF9qbRQmi/EO/5alN7+JfC0BAaoUVOmTc371ls6hyE+ATZiyYTeSEEkRBobIiOGm
	 Kgr7iiPQ7BcSy4WXSnL+h4zG9fmAXS+WhIXvBBmBM9PEAjsFeR4ZtvcBlp/m12QRF9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="DIOUKY/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2A1606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DIOUKY/w
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a1623d0so1824196666b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:08:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796281719; cv=none;
        d=google.com; s=arc-20260327;
        b=YYTL3G2I5GzHTM+bv+WSGp/fb+pZjzJ0xs/RFGK80atQNuaFwFNB4atKju96jjtMDP
         aiitBO+12KQyCUpv5t8BPzFGj8sOXlKx+k6hJBtOFgnygGuHvNWprRZS5l2+Y3U6/Nf5
         dGpUUHWrHFs8QQNdbynbPAPJJnvYu6MJqnsQXZUHInCgExeJg/6MMvrqBFzsS90UzfIo
         OBbh+VGZNYbNhiEiGezxOcKy/3k6a42dhhrogWkPLLfGeEwvjPAipUYO8WyuZXwH0GA/
         OeUj6cK0kFK/1HC07ZPtshrdHvuAylKhxoy8/XT/OpS1ZGWvwjX4uaQC4DyDie7vuOv7
         eptg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        fh=PY4aCOZDr23JS1PKwfSDcDyRFaH7FvSFAOecJQKOpfg=;
        b=GEvqNDULllMhKZHjcO23iHGHDT1SCpOBrFKhFu55tx5nDJlprP/oxMAv6nfl0f4dJ0
         BvZuNN3LKtZY4M5d0IkbZjHU73dl2SrbPBl+Suxg5NKeg4LsvqT3/hwr6rEm98CzOidl
         lpASFC4KJTsBxJYcnyeR5eYc1V0CP9ghNnF3I4CuULxnRCpS7rDd6rFNGFetIvFUjlzx
         /AOcX5y0g8scS7dgNXWHXxqGOU73rT+IwFiveOx4d3cAOcHW9D/gQKPIIn9mrTJvPFGc
         hMnreeoxf7tRSYTEaCBrS8uizTtFQoI7c/NrFl9J97jd6RBMJPgM3tGZKsENvdH6f9nk
         BpdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796281719; x=1796886519; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        b=DIOUKY/wPjTpzn27+XZICEiVuAFAbVHrXMGg7dpiLtEr69teljxbFNjDrUOuk2Unnn
         6V0VYj8IJCGbH1QKsj512yvAf2iqoRG47A6sGwJ/GbNnWhJy1HLnylk3sCM0bBtvgbrg
         kyIFwLdXO6Gzh8y36OWT7aK5Sh65fEzAnNn1JT/VQR6RM4D5KoDhtHeSYvE7rm5j95Cb
         QykG43YPW9PwTXaKDJ6hGOWS4eh6K1TVh5MHme4v07ZkRHelpM5eeCHSlvjeGUVZiVuX
         LmDsJWkvp42yek5v1mwILFDwmyGwr8R8n0lv2qgkluCe96sFn41aNmgT6YgFCgEoPhVq
         3sNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281719; x=1796886519;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        b=wt7WTC+rQLJq45CdqxIvhqFmzR7dIyU9KDdAyLmiBfBNaAdjA5+K4xErxTVas18jw1
         HRg3Wr80CbvNp/rKkz2Jhifw+pAvKTDNRxZXZlf5Y6B80pWuYn91wS3uR4Qa2/65vdut
         htiEheludRuJhym55LT8aOz9l562xALlataqIcRVsQbCLTKrsr3MM8eOATfUqKt0E2/q
         0zteFElt75JFV/yC9Jtgqqv8cbs39oQU6QgLt1GDTnp5f6cLdg9j1j1E/BftvBduw2e2
         Mn/qz94pQYGW7Gnt1CYKvR5a8P8NZLav7I31rf9njpqC77mbS+S2vpJBL0f4L1YZwOlh
         vWXQ==
X-Forwarded-Encrypted: i=1; AL+hErH/TWQ/JFZe9M2a7KdXbbL4QmvYUfEvtC1P7lYS8FejZjq02AuHhWLJM9KKeFv/PbO4Nk++38o5dGNvwGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CpkUhcJCuFXXuMnzSEg2lrHFhrl/QV4hEHrUs0ONSEWjvgkFb
	rzDWMilsbhDxe8daI74d99aZ5SSYdzkDGycLpT2WidRa0tKwOdLBNTCfCpo9S97NXv/mH+622n3
	wWZgZujes0kF6lNEmlntF630WqYUgX+F97i1SwQb9uQ==
X-Gm-Gg: AZFdTZchlLZ21dk25hLoQ767RwZgW46SBy2BBlGzJCdxjUI86Zrb0xEXGG9EdY4pJ1b
	F0Fop378Miv5IvouDf5q3bJqcW5gVHPe/j0wtPaJaCa+QVtCEEPrd00YVyJlffkF5LKP5G0ncA0
	3o0DpbbRdM5lcjXdqd3hUnjQtfEcBSdck1sZZsyYjKNttGL7GVVvxQPlrLqY0fguzUSau+N7i9T
	tBn4Wa0kIGAwNPBslnzm9CDa/hvsURgcADL+YLRbiCMDVkCiOq1mS8fTYmTxiXlW1GtufgkesPh
	KjNWTQj+6sBUThKLMcGo+yZ4MOOrUFvosUvEUfivgruJmhE2JtGk/fx+Kn6Xu98cWeAYMpmivEJ
	ZexIIezHxE7bJOeOdqx0FAU9tN+QH0SvK6U1IOT+u+131gvsWbUn7IwmGmA7j6N01kgDwSAIkLj
	hvHFRofn7qCzzdFLZJb62v/Kj2UjM=
X-Received: by 2002:a17:906:eec2:b0:c52:655:7102 with SMTP id
 a640c23a62f3a-c520655732cmr1269921566b.39.1796281719170; Wed, 02 Dec 2026
 23:08:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
 <20261202120022.538690-1-amarkuze@redhat.com>
In-Reply-To: <20261202120022.538690-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 08:08:28 +0100
X-Gm-Features: Aa3M54pYmSmdlVxmAZB_W1Wuvwz689wu-BmEGIIbaN4zDGGH5zfVHGu0kn4Uvts
Message-ID: <CAOJNxRLYtik3sBZNefmvC=s-VScfhDkYcWqTV=6pvmfQvi8-Wg@mail.gmail.com>
Subject: Re: [PATCH] ceph: only check the caps of a clean file early after its
 last close
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the review.

On Wed, Dec 02, 2026 at 12:00:22PM +0000, Alex Markuze wrote:
> If data writeback finishes shortly after the last close, the completion
> check can run while the recently used write caps are still wanted. The
> new guard has already skipped the idle check. A second client opening
> before the wanted interval expires can leave the MDS in MIX beyond the
> time the old idle check would have run.

You are right, I could reproduce it on a vstart cluster: write 4 KiB,
close, then sync() at once.  Without this patch the client gives Fw
back about 10s after the close, with it only after 65s, when
caps_wanted_delay_max is up.  A second client opening the file in that
window makes the MDS revoke them, and the new client has only Frw for
20-30ms, until the first one has given them up.

v2 will queue the file at its last close again, dirty or not, and skip
it in check_delayed_caps_list() only if it is still under writeback by
then.  A file whose writeback completed in the meantime gets the idle
check as before (Fw given back 6-10s after the close in the same test),
and one still under writeback is left to the check at writeback
completion, which flushes and gives the caps back in one message.  The
caps messages and journal events per file stay where this version has
them.

> In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
> Fb. A third client can then complete a write to a different part of the
> same folio, and the mapped client's later whole-folio writeback can
> overwrite that write. This is possible without this patch too; skipping
> the idle check can extend the window.

Confirmed as well, and on the base too: client B maps the file and
stores to bytes 0-15, client C does a pwrite() to bytes 2048-2063 and
fsync(), then B's writeback of the whole folio overwrites C's bytes,
5 out of 5 runs.  The same test with pwrite() on B instead of the store
loses nothing.  With v2 the patch no longer extends the window.

I also tried to fix it, two ways:

- Have the mapped client wait for Fb in ceph_page_mkwrite() when it has
  no lazy I/O, and drop pages it cached without Fc once Fc comes back.
  That closes the window, but a store through the mapping then blocks
  for as long as any other client has the file open, even read-only,
  and two clients storing to a shared mapping of the same file wait for
  each other until one of them is killed.

- Keep a copy of the folio at ceph_page_mkwrite() and write back only
  the bytes that differ from it.  That misses a store of a value the
  stale copy already holds, after another client changed that byte:
  the other client's byte wins.

Neither is good enough yet.  Since this is not caused by this patch,
let's discuss and fix it separately.

> The CephFS POSIX documentation describes a cache-coherency limitation
> when a file is mapped on multiple hosts. Does that limitation also cover
> this case, with one mapped host and a separate ordinary writer whose
> completed, disjoint write can later be overwritten?

Not as it is written, I think.  It says the mapping host's cached page
is not invalidated when another host writes, which reads as "the mapped
host may see stale data".  Here the stale page is written back, so the
other client's completed write is lost, and the writer does not need to
map the file at all.  It has the same cause, but the effect is worse
than what the text describes.  At the least the documentation should
say so; I can send a patch for posix.rst if we agree that is the
behaviour we keep for now.

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 13:00, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> If data writeback finishes shortly after the last close, the completion
> check can run while the recently used write caps are still wanted. The
> new guard has already skipped the idle check. A second client opening
> before the wanted interval expires can leave the MDS in MIX beyond the
> time the old idle check would have run.
>
> In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
> Fb. A third client can then complete a write to a different part of the
> same folio, and the mapped client's later whole-folio writeback can
> overwrite that write. This is possible without this patch too; skipping
> the idle check can extend the window.
>
> The CephFS POSIX documentation describes a cache-coherency limitation
> when a file is mapped on multiple hosts. Does that limitation also cover
> this case, with one mapped host and a separate ordinary writer whose
> completed, disjoint write can later be overwritten?
>
> Thanks,
> Alex
