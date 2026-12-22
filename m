Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923409;
	b=k3TFj9+YgsDcI/47TNuB+m+tgItoalM97Yn3ipMhTqzyODbaaoRkxh9nlbElw5TdOsWU
	 TjBHPOCVn9loHiCMwaNq6GzmKbOq4rdksG2tU/DagvnHORdVLsvldAU+3P0ipMqN0lDSh
	 DyFFB7mf9LVDq1mw3Ew9Nxwis0Zp7XeWA5nlRVkhZfvIY3q1z4JtuBswVESkmwJuxxV8W
	 4HkkkNeywmr2yGAaUAWWTsx+eyJykQrd/RSupLQrevmq4Qu3WnY5n1BjFUkIQHhSgetyU
	 WCTqV20YlHnGtgwVgzZZgjs/UAyf1Y1UY9TZVdvpC/9up+0SkOgSkyORLV1L/vYGbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
	b=xLQGygLRUINbdw8iQrI/9dcjH+HRVoHRsyT3Uk1tx21IenwBFGwRIu/EaXbZpZ+6ws0J
	 alH+AD4u00BTGihRgigt3ia3I1JTFYuAKmrYu1t9LFoIQWxHJCNT6h3rIz3nTI3QNdjux
	 sAPTqoJBQVu9ahChhMZAi81FXEzKLP2i1YuGMKjJF0tZhNW7/pITpP5GUZODdZgh4jifJ
	 PGDLPL7J28D8R7mg2QHhdu/Eb4mTQugDOYRXaIUrDSjJsI+W0oJqOo3jqc/L4aYbJnwre
	 CcsAoaMzFnG0RJEjYkc1H5oLz32lfd0UqQkx+173Y5fgfWztXF6JhFagASdaf2avZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB07C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB07C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so3835455e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923407; x=1798528207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=ZAP+Be64Ts+YMlunZXAtP2ZzlCBMSTxwQF9KqGwPY05Pi5wi/VcR8WLk8GM2jXyJ5X
         MsEpZ+77mjITzMXiv03SPYroy+sLhlQ2M+veFh2y1QPDwUn9l5BL4w9bfM5Xlmr/jfr/
         5nID2y3Y67FlW/XU/kDNUHtMli4UIawQ/WzEKQpQHBcLNBYJKWp4HZm/QeX2nPcPyg68
         4vAEoGNMCEXtIYTU8Gwu97lLLgcPNrdJ5Yl6BwzByeOFUk6N/+s3qsJl94rs6MdbRAPH
         u+5N/lHpaFiyOfC9Uc+QdA7guOwZXV42G+//56XcAKOba722bdPZvMvvI/P2O6zKX6x8
         EEcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923407; x=1798528207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=J04bpCaui1CQKBVBq0OVt9FFsDFE8a755f8Gkuudx4gCsqSdgXzFpSvNtkdcBhn0MK
         49atv/xdbDs6eWsrcXAO/QhoKLy9vgGNN71zdsM/vV3zz6zYb9N0KWGX6K0TpEQCWl6B
         qwCavZzeD9YVweOoLxjik+QVBNsXNT7BZ6qyJZJdT3P6eVAZroU1/T1Kaj6u3FBlAG6W
         4pMQzLYAzXIbP+vlb3kDzVVxkjAc3b2O9Ms2ZMKdZLGP8tPOYjn42E8KMdia0K4AEarw
         rlFAZewFZdgTQhHy8ygTknkSd/wplOcDozG9CH8jon5+Ie55k4X5/pu31zUxeAerFQM+
         Xzng==
X-Forwarded-Encrypted: i=1; AL+hErFcIXQHJRMmXS48nxBoRJUB02wcRqmlgm6FtWDPq7YTjD+XodjeSQsDQrwKOch9NmYOzDNOdOWvLLB/+8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrVrTMsOcoY91Pi212bggDpvLWNAo5NLra3OLbk3+5jvCLQN5S
	5/7lCWJN59l8aHUzhcIUvj5JJaDtXXq7Sva4L1Ne0PF9eWWbDvAx26ySQpXzi474kAA=
X-Gm-Gg: AZFdTZdBQ1LcUKwZIDkIKb4ELS+JoVyCk58tz0NsuBwsxDQjkG5KInBCne+W1Up2ytX
	zdFy5cF/4+7JSj7NtI+uK5T7HVlOuyzZN+FCcQVRKAwQpDmykABT345I/NgBTnCnKa01jnP2gA8
	J66FDuFSMB1R8ighLhOA/aK6jNTD8Oy9ierxwjrpdWYJEi6WgOk7bUD+LniYO6IC1+8XmEIK8dQ
	450sv5Egw++P65rH/DEH3bKl62yMEwegU6e0Ko+9OwKmglR3Nxmh6YR7h9CCzEMFVsw+bZKCld9
	2fna9BiTW4j/j2bPH/egG9avzRuwLltDJJHEoLYsiEgct9TIWXEJYhO9fwZ3qIZ6n3dPe3mjTyR
	IJAZxaqIhjguf3aUVaMD4f9TrhywiGGnW+3dDF8EvAzvlas2lgxLFezipm3jtAq7R/MZVy5ZOk9
	1C7lqyjtEOd0dUykGwBwSK3TVQZfM88l5CG8Rn4QAVmpAGRWQgA6P3eezPpaf89uthp1a4sMftL
	bli9TTh0zIH11kSaFgZ9N7hlYjdSVgEiy+DTkZy1EQLH2Y+CnTheAHUIdwRPwm3xj/wlvOp7rWq
	dtao5bM8HHPCptDnXbBEPLiWJvBmrkAlV73HuSfYz1v8QLZJWAclZ/42mjtH72S7M7gYBVohDQU
	Kc5nMb8zGEFLOhkwGUG4YAhx87GJZSELBcyjSKGxOqkC8wYQjklM6fP6Omjm4TBiuxQoUEhxlG6
	KUYzV81n9wnbGC3zVbfNXKHUHnLCpN
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr19187585e9.6.1797923406611;
        Mon, 21 Dec 2026 23:10:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm61553455ad.15.2026.12.21.23.10.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:10:05 -0800 (PST)
Message-ID: <77264e8c-c1fa-49ed-b005-90afb2065ec8@clyso.com>
Date: Tue, 22 Dec 2026 08:09:58 +0100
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
Subject: Re: [PATCH v2 12/30] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
 <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 04:35:10PM +0000, Alex Ainscow wrote:
 > +	checked_pool = t->target_oloc.pool;
 > +	if (force_resend && is_write)
 > +		t->ask_source = true;
 > +	if (calc_migration_target(osdc, t, &pi,
 > +				  force_resend || t->ask_source)) {

Hi Alex,

With this, a watch no longer follows a pool migration; v1 did.

calc_target() also runs on lreq->t, and a watch has
CEPH_OSD_FLAG_WRITE, so the first force resend epoch of the migration
sets lreq->t.ask_source.  Nothing clears it: the clearing that patch
13 adds in collect_migrated_requests() is for the request's copy of
the target only.  From then on recalc_linger_target() always gives the
source, also in the loop that patch 15 adds to
handle_migration_redirect(), and after the migration has finished.

I mapped 6 rbd images from a replicated pool, migrated that pool to
another replicated one and waited until the migration was over (two
runs with v2 and with the fix below, one with v1).  Pool 16 is the
source stub here, 17 the target:

   LINGER REQUESTS (v2)
   osd3  16.dc4edf76  16.6  [3,5,0]/3  rbd_header.12c83c4524fe  WC/0
   ...

- v2: all 6 watches stay on the source.  Each ping goes to the source
   and is redirected: 24 pings and 24 redirects in 20 seconds, on an
   idle client.  When the primary of a header's PG in the target is
   marked down, the watch isn't reconnected, as it is linked to another
   OSD, and rbd gets a watch error:

     rbd: rbd0: encountered watch error: -110

   1 image in the first run, 2 in the second.  The same before the
   migration only reconnects the watches, without an error.
- v1 (rebased onto testing): the watches move to the target, no ping
   is redirected, and marking the primary down gives no watch error.

This fixes it for me: a linger request doesn't keep ->ask_source, so
that it is targeted as in v1 (and as in Objecter, where force_resend
lasts for one _calc_target() only):

@@ static void linger_submit(struct ceph_osd_linger_request *lreq)
  	linger_register(lreq);

  	calc_target(osdc, &lreq->t, false);
+	lreq->t.ask_source = false;
  	osd = lookup_create_osd(osdc, lreq->t.osd, true);
  	link_linger(osd, lreq);

@@ recalc_linger_target(struct ceph_osd_linger_request *lreq)
  	enum calc_target_result ct_res;

  	ct_res = calc_target(osdc, &lreq->t, true);
+	/* a watch follows the migration, it has nothing to ask the source */
+	lreq->t.ask_source = false;
  	if (ct_res == CALC_TARGET_NEED_RESEND) {
  		struct ceph_osd *osd;

With it all 6 watches are on the target after the migration, no ping
is redirected and marking the primary down gives no watch error, in
both runs.

(While a migration runs, rbd now and then gets a -107 watch error and
registers the watch again.  I saw that with v1, v2 and the fix alike,
so it is not part of this.)

Thanks,
Xiubo
