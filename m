Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600486;
	b=LmBVZxmIQ4sNSXRrxt8gc0tfoi+e5+8ZV+vNPFEoXmV9xNub8vBM9tZxCjGnAw9m4/iM
	 3tOMRt8dRlkO14aULLpFYSbffOX1cQOu3IVRhpWApVYL5fdzTOK+85cwBzBSzwKMGe1X8
	 TgEjmLVT6l+cF41U3Wl9w7VlmqyVv/0SY5KWd2afQw2C0y043Cb3lcdz7DNCz3E2Ue8Qo
	 It/o2EG7c6zSuRKKdda1AkYgBamGdLsPvDHVIg/w/686XwRCPRadwCqC8d0kW4/3/fmN7
	 mp2dG01qkutlWEdL1N75aq62aDZgRO+f5nRmSvk8zoCGL6EV1pZQWlQ6chJoN4ZlHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
	b=OwKskveTGVy0cTynjrdbH1Qyi01SD+TGHxn8mJGx1n+Az2zbDjl7oW5bZI6ZrqIKgECf
	 jov3QEnHnJsZqm633Kp8KVRVRx3q1F/o8oNrtmDf5pn6kovghJdDVJMvWvbP0GK9Tputa
	 JALfE1GAwqFKE2zyAMx1u90kUkc4Jez9SwKm7sU8P4H012NHxTg5TgcqQM1nFoxI8bZXU
	 ewEyACWifjf5ahaglwKvkr2pzSEQ7234mnbL+KSnRxmkvGw5GuSfcYfb3YH8OqMLQWaKK
	 Y8+sFX9yEB/KuKd1EfyCU8hKlFloKAFTOBrRDzWg5T36JsDoS1VfT8EzCJy/efF5maQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="v/i1SIPY";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1BE606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1BE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v/i1SIPY
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559930c761so276834866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600484; x=1798205284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
        b=v/i1SIPYvuYm9DnfoxB9LkUHWv5SPwMqKv01IXVtMFoZhfmg98O3T39j53thQD+lEY
         hges4jX5DT4VWQB5KPYbwlAoUutgI/FBd/kvZI2XJEpFVLBp9y6H5HwJseLx+ApiV9hO
         coNF73jKzYl0kBLOWDoOJPOPQ8l7k20S8DfKKUiKXKf2ak4mdk3HgEgoikUDj1EPru/g
         dnyfiFGBkhKrxjO1QUkxaSTWxYFUj7hEvi0X9BI+4zcyeW0YLZ81/pegZJr/NMZsNEHj
         eulixdfFtrMJfpYPXpR34V0wfoQT03BqkbpILVEvogDSVuiHqgDJv8zZZ9Th3KGT7RFM
         fIEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600484; x=1798205284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
        b=onz3uVt7/BropqnD1AHqexLYVXkFFrfrCnhrk7/2yl5Yme7wn1sIcsSy522obzkRsn
         XNCTrhakhEf/5GkxCiuu4LlrSNwj4ueuNWEfKciE3fDACWyB8yh+3QuxWGRGi42feJaH
         xdJ+wC5TX99w/SpGur/CUsH7v2+eau5nIqaTTl2qeAWpxcWG9lutMKfsqVAOKtrCeCQk
         sDOnzJRMeoE7b07YmlrbWImryAm7Do6BJtuiFBdV/P9HBTmFkUPoPBGsZIx0BV+2bz5E
         9OBbjw4O9ynNRARnA2M0LeZMuEIWx9PuUt+o6uW6MMkbGg2LQvDKHF573JJdCQstfBSM
         iTGQ==
X-Forwarded-Encrypted: i=1; AL+hErE/BPiyqKnya4XgALbEPfy1RAOSmXnpmx2Y9S1wRiy0KGqIow0hte9TtQQ25uNR2iIgS3rzG6Z1PGjhcbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6hyB1CUkEACXxQ4bhi3d2s+R9dGvAC0mjhrIPpuwIUx6vy88s
	P1WZ5tvvE3cIhnFwkoDTgzKIdI3Vi3H6Je4Liu9MnE48A6TzGCsQXWPmIiWS1G0j0g==
X-Gm-Gg: AZFdTZdR3S0I92RzmxSZYs+1TSL6YhjHvz05BO0z3HUws7z/K9blf8Jcztmk9UplUaH
	Q11iyQzGPJKZSRrQfxnwl5gm8n76KA2WGRCuRhi1s9EgNE01723ovDVWOHVpvNUlZ0Xis/qjG3R
	PAemdC83wjgfN8VECMGte5AjD67cwqbbAR3jPnqo0Xd2KsmReqA7OZ0o0FJiLZKqNWe+17arU8A
	YaQfgwbueLLRvmMCU2N7rL+1ZjjyKD5wz50kDr0BpRJLxyXHMtsllPyIHfdR/KiqVwjM/9jJIJS
	lA+Cjgq4DEADTHTFkrgUUWoL01CH48ePD0kZsnZzY7inkHWKWoGCm/0L4an5HOKAUB42yGt+25n
	I9VS/6+sMgmx0sm+l/m/KcG3NMcsuYKnzmlkplZ4BHsG8PtsFTmySd/sXUaKUrf9l5NTuPENnEW
	Q+hddGcOkCWuM3sZXwMlNrS9JGWcDB0CVuzPGH8R3ajY/9buc8X8xdYyjIx9vVSSBstRQj9e3Xd
	QaDLOtmyLCBXYkbftXKWEALnitL0BajNlYFnKIy0LwDfV3I302ZJlkiEIANCQxyZRGn6iZQgOpS
	yLOQezO6ZEPok/qx6927XWAfiL7S5XNilgnxhC7f91UAY7REo/v07crhjRzX9exOFZS/yJG7Ide
	B+C2oDCzIOM4/AAt7SKKbQ5AZPstGJsEhPNZM6JoYM+4LQfbnzpt127I4Pb7fvdDYE22laCda0k
	qQuS/0q8/7RNLKD4SurE1PCfjFbqbrwUhJx+A3AwcYmCHmIxGl7MfNtbqhAjnEtSRYQ/k9myoXt
	ywIY9PSbFnsfxdr75czCp0RPqhRuPWUmbCvsQmnmLYYjf3psojr2iUpoxINqgacTlactzqTZpZc
	XVDhhHXI1IeomIeGYc6bvBaQ7CSq+UjCGafVnXQZfloJ6IlIVTbPm7tt7YqCiDk=
X-Received: by 2002:a17:907:c1b:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c56a35bfe37mr374877466b.19.1797600484120;
        Fri, 18 Dec 2026 05:28:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae328sm265994266b.11.2026.12.18.05.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:28:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	gregkh@linuxfoundation.org,
	stephen@networkplumber.org,
	sgarzare@redhat.com,
	linmq006@gmail.com,
	juvazq@linux.microsoft.com,
	namjain@linux.microsoft.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Fri, 18 Dec 2026 14:27:59 +0100
Message-ID: <20261218132759.1870069-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de> <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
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
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:09, Erni Sri Satya Vennela wrote:
> would it be okay with you if we fold those primary setup-error improvements

Two setup failures on the same path stay after both series. Each needs
a vmbus interface or ordering change, so I am asking before writing it.

A sub channel offer that vmbus drops is never reported to the primary's
driver: alloc_channel() failing in vmbus_onoffer(), and
vmbus_add_channel_kobj() failing for a sub channel. netvsc's open_chn
then stays below num_chn and rndis_set_subchannel() waits under RTNL;
with your 9/9 it waits until the primary is rescinded. uio_hv_generic
cannot take a sub channel without its kobject (hv_create_ring_sysfs()).
Is a second per-primary callback, called at both drop sites with the
sub channel index, acceptable? netvsc would count it as a failed open.

> so the maintainers can review a single consolidated series?

vmbus_device_register() probes the driver before it creates "channels"
and the channel kobject; if either fails, device_del() runs ->remove()
and the channel is freed. hv_sock keeps the channel in its socket past
hvs_remove(), so hvs_destruct() later passes the freed channel to
vmbus_hvsock_device_unregister(). I would stop vmbus_match() from
matching until the channel sysfs exists and probe afterwards, with
device_initial_probe() (honours drivers_autoprobe, not exported) or
device_attach() (exported, ignores it). Which one, or another order?
Both failures need an allocation failure. Should these go into your
series or follow it?

Julius
