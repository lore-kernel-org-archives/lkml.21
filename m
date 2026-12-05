Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796459760;
	b=bpLO9g81uxW8dXf4HKvrPXz6hsboALNRu0NRZ1/5+2H7GKDIUNMiIpy+IxQljt/MVjBv
	 R8niWafbxPVcmF7xh1EMWwVdxxMcaO9IlnCEG3faN4/Bi2lbzQxI+YE1QWVVytgae/Oxx
	 EbBo3WiXgjAMzPyFwCkjcwcFjIhrnA4wAQC5uiMwR9hdTqXUam/G5YRZedKV6VLpX5FzN
	 Z51gqyBqGr9QV0kTas0IS2tLDklf25ZTwX4l1y7/q61NjB+qBygyxkjce9Bn2ERK+qACw
	 wgH0HDAEcAT8WLREbcDBzyH8V9BXgMP/+w2SThawvcEh3vaCBFzKUeN0KG93JCFHOhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
	b=aM1ep5xpy3oFVNCiJrNhf4/OwEA3MLuM2gRtOLSaqIAQmBGAAWX1/m72DX5mTACMJmWs
	 0gdCI5cUFa0OgDiREXxjAvOMGK/QhKsl2w+J2WbInoF3e4ZnBXgTvzcz4RI3lRRp/a3wv
	 P6lrEo3Dm1vij93FnUrjBy7C/m3c+QkS9/Vx4csbV1McO/qLEKUC1Es2b8HOmXnypK/zb
	 f8xTrxiJsZhY169gAVh/pbYCVrzVq0HLlMHrHj3P9lpMfEc8O41tRuo/tMNIkKcpTQDlK
	 HLzKrrJZoAtM2Dki29xZLqnkJcyTsLEZHYZ0A/w5wrlf9egRW24rvsKDqcQE7HdH8DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9h7foML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB71F606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB71F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9h7foML
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso657412f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796459758; cv=none;
        d=google.com; s=arc-20260327;
        b=PiwymiM/BtmAxHSDmW/SVecwdvMvwgIPeqb7YVl47+iLoTVr3D6Kog2PRJBTOyKpuy
         WADbS9k1dlqlJkPQNc864+A6MZGv5CE/AKCnd6i7TbqTcRjHnFDPTQ2x/hX3jdlftoRD
         Ss6W62B1WweOmpoyJovXd2/HIiQ7b7wWONlmKKRppmCkSYdgl5TIME9oBflQTje62to4
         EyYOHhgPfSpmEBW2yTUG5/tzHjl1ICYuWh5g+sfQVns9XkuP2OFdBDqVGl1+eXqcKP2M
         5o1h5zmOjNsFbdPrYZNQ2QWQgRJJipuQeAhB6xhEx65NgFw8UlD7lasGM3A3oI3ybI5A
         CbxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        fh=gGuYVepD57tZqmUf4xc6k9VSL2v/eYUDW7tmlEun/Cw=;
        b=TGHeZFXMj5F617fDbWYXPYInnxVO43FO5fazXpvs5WCn6sJ0rE+MVfZleGX+QHn3q+
         kyLREi7OPFYS26jYiFGwx32gnLhVM6QYasgrzUu8n0h25z1+jFFLHvxZ3ymoUKluZKAu
         t4Qw50W3AWPendrX0HXmktFDxY7WsaddyWN5+16mr80UjGPtnInq3uOooD7pIawOluQN
         O0g6t8qC6zzm19vRW5GKSHyXBpclUzr5uNWhphILv5KUCyn9F0lIjMQ/vRvhe2Q9xSRW
         s6g2Z9LN9Oxw+8oLz//F8+dMKKTNYsRoanh5XH0v97n5qqNvWbKYmvxT4PzOyhS1Khnk
         GNeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459758; x=1797064558; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        b=q9h7foMLdkVepQleZF/47oUvijKr0Glc1j6erHZNE6Do8PyDB33BumWVhtyHOGtfZN
         pMidQCKxNaX7j5ny4li0HRtJr2gngLjYSnpB/CQkVlJy9r0GgHmFuRpOj8f01DaZbM7H
         ZyLd+CjS1QkLd5v1zuIgpSQquQ3DkrBLMx0DRrbhYOzKMQj7YndfvgavteBSkUOup+y7
         gU/brA64+fW8ltrd+SSQCKvsnimYpY2YliqHGtQdWRXHbd/up0xThqxdZbTsAWzRm7EN
         jDT+7FPFcTvtvPWq/aPRVViOv3qMNkK0es7RadB3zboKUJj2mcWyQFSE6T8NU2jKcRbf
         TSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459758; x=1797064558;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        b=W2xlDt9DX+uunzUcbmERd0iO6tgY9Ek3qUtiJ8GWhu/AsBnacrgXnTk8dSeMHJ5viG
         tMLZ4YyU+hkrNPp5Zi5ryzW7lTnetEHa73Owl8oKRmBygLIuP7/8wG+S+18KU8kKlEnh
         vnzZ7vnmv5oA+swPet4OJbbgTc7UicrJJqvMpqd4j0j8PPsk9sduaSS7d9DEv8wb0g7U
         8iSumUzxgXbHsJKJ6XSjrrva/HKiOyI02nWK6Ds01wIob3AZBNrUO7YEvNXsbTr2cyX6
         L4YR8bn+leCE5+nf6+f2I3cH5sZLIiXpwfkJoSEa645n59y3Z8kuKHndTg1Lb3MpzvDM
         iZbQ==
X-Forwarded-Encrypted: i=1; AL+hErGIbQf5XxAR3F8V+jJnA5lp1EZN2+6xjhS8x/wHtdZhXDIK+I7WIm7mP/djAx6T6cU1qug/6dYeyqVl2k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8VlUSQDF8qxlbJhYePyozlXgbAVfyP/oMUu7KaEa+W0A+p5Dm
	jnfpPd+9zuPIONq4SDt9D4lFSJl3Hqlfb0qiAo/Ev1aeEzDTs/8ji6Gj7OuwuGwRbQOlk2k2R26
	ERnJTO38B6WCDGPHF4A7PLzo3pJ0Ow86k4UkQ
X-Gm-Gg: AZFdTZeJwv0kS97K2IGXhkcOKEwF4qLChRJ1RWdGgfyk3uEGxuw8L8ApLHLdy8NjfV0
	Vjs7iYDpHXjrKUuyrr/gMe6a4UO7WECKhQd4LDS8wIaLTS+V+B5+5f+ZKUM8xS43bfzf9AiRaUb
	RTMwXZNxvQbexBqKpZyabzARO+mxy/sjoPoHWa0PepRCDoNmpoJXD5UMq8mif7z3na6yv6ApFmG
	QaVez+YRCW02vO4ZueDzDewe9JfCou50+CFsxgVq466cSY8/Atv7er4kX0z3ZCtFVNVU/HO/mjH
	JIQdrphZ123FMPMeuHJyYXsFOonlT3uvsyc4DqnI1J5tM4dPFW3gCW1Z72J1011FQvMfmjHJCKP
	lWK5HCuYJLUCZuIRzBFhKlGGxyrGsXRSKXRpYCbrTkE9Azw850Z/2p1xet4fVpEllQwLDtNuyyD
	ENfUa0CGtiGAoyzj/jzhaBukuF67H1D2PbzMAx8TPR0/ohWfZb
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id
 ffacd0b85a97d-4d1eb7d825dmr6286514f8f.40.1796459758115; Sat, 05 Dec 2026
 00:35:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yudi Kurniawan <yudikur245@gmail.com>
Date: Sat, 5 Dec 2026 15:35:46 +0700
X-Gm-Features: Aa3M54rWdePSnwRny6cjrwHqeNtn075AZwhzTEeM14LhNCKbP0Jx4W29wGbcV1Q
Message-ID: <CABWqakMY7ukJShxJEuP3L7SDzAOimaYrhPPcNRG8HrqQNga_vA@mail.gmail.com>
Subject: [PATCH] media: dvb-core: stop the feeds that did start when a PES
 filter fails to start
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dwlsalmeida@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

this is a fix for the syzbot report "memory leak in
vidtv_psi_service_desc_init (2)":

  https://syzkaller.appspot.com/bug?extid=acc3b75c010446ad403f

The bug is not in vidtv. The reproducer opens a PES filter with
DMX_IMMEDIATE_START, adds a PID with DMX_ADD_PID and then calls DMX_START.

On DMX_START, dvb_dmxdev_filter_start() first calls dvb_dmxdev_filter_stop(),
which pushes the filter state back to DMXDEV_STATE_SET, and then restarts every
feed of the filter one by one. The second feed, the one added by DMX_ADD_PID,
fails in dmx_ts_feed_set() with -EINVAL, because dvb_demux allows only a single
feed per pes_type and both feeds use the same one.

The error path then calls dvb_dmxdev_filter_stop() to undo the work, but that
function returns immediately for any state below DMXDEV_STATE_GO, and the state
is DMXDEV_STATE_SET at that point. The feed that did start is left running and
the driver is never asked to stop it, so the mux allocated by
vidtv_start_feed() leaks.

I reproduced it in QEMU with the syzbot C reproducer on a 7.1 kernel, 2 vCPU,
kmemleak enabled. Before the patch kmemleak reports five leaked objects with the
vidtv_psi_service_desc_init <- vidtv_channel_s302m_init <- vidtv_mux_init <-
vidtv_start_feed backtrace. After the patch the same reproducer runs clean for
14 consecutive iterations.

The patch also clears feed->ts whenever dvb_dmxdev_start_feed() releases a feed
it failed to set up, so a later stop or release cannot follow a dangling
pointer, and the stop and release loops skip feeds that have no ts_feed.

Thanks,
Yudi Kurniawan
