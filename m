Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867140;
	b=uhXLQkPjFighUJ/fPGbQVm/9d+wRlL1x5Zx31Vz98t2P7FCikCqAt7zU6TQBw+YOMncS
	 OcyscKmmb28FId8yfRcF35BzsMlP8bZLc2ir6iMCLA+VtOXO13CsoclLZAFmYkcRFRIz8
	 WT0TcF8Vz89IV7qDPUzNVR4bjpxF9e0bwJvJ6l+iDvbZY07rH5kn2PUCAjlJrGf7FkBN5
	 XT+9cdYh2+XmrtekULzLeERFAdcxRBTDWiL7IDne6nfsuw6QgLqzsH9MaEvl+4XQFlVrd
	 cXA3Dcg2M9olzmxihpcEjv2PdFCvNyNhlVdAKmiLPwS0R7HBpVAj/tAwAK7gglTvqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6HenHduSIqX4OQ2ngRcJzU9HUWLX0+06icvnZ3PcjuQ=;
	b=jLgnJFrz381ci2vP954yO45KwdXimentvJLN7OL62Kn25NYG1u/K1WSkovi79w6PSIce
	 PgNN7xSRFctaIm/lahVlYVPJjH19PEDQxEscgXqLxjS8H/EIEdiljtNSN/AtHT9k9bPMF
	 BOS2p+u5cYJKwroBMqpEE2RiPDpYsrrEHjRrY0+072/TbSpGZO1i3k5aeS03v8seOR+kI
	 FZ2+IqbC/hzgRJAHl5/heEgmv+3OTO6VU5mzi4VbU0Mt2y+xwzRGuE4791eC5NX0MP8Wj
	 JRPXTudeEjXejlMJ7kBUbYRu/5HfmjnWISeQNb0WQ/txPqj3vzK6Z5YY8IJZZW6eUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHOfjSFi;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24F5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHOfjSFi
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so797689a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867139; x=1797471939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HenHduSIqX4OQ2ngRcJzU9HUWLX0+06icvnZ3PcjuQ=;
        b=NHOfjSFir3HtzZFosesJYP5RUI2akHiUUKdjIIvHKhki/+Duy88ijvWWC0/ihKzzuk
         TNOJERuvssEd/3UWIwW8yUfj8ISMljSnaUtHXuUwSQsr9GJdw3DaQ3ceflEzmKiYTpV/
         MDgPmFVIBjyrOUL/4QXSJJwtDMjtCJvJpYnSX/CehCTah+sGeAa1vRZMlSuL7udRsx0A
         P5oL0SIjESJ8O1yPkMxUYtKbug6cYr+tJCiK43E3mzxsEAyj5xdbH49ZcW2oCeYNhQG3
         xG/4ljl4Be47tL+XuQVvf4AjwmUE/8p8+9QlxMTNtibdh4blZHtW1CqiiRqbsl4lAAqS
         /a2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867139; x=1797471939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6HenHduSIqX4OQ2ngRcJzU9HUWLX0+06icvnZ3PcjuQ=;
        b=qMkp3noFiWWMnaK/qj7vvXlmPE0n8Xp6bLchBSgKswP81giNsxUB3U0hN6TXSXg9Nw
         Wh4XSFDJs9HZrcYdb6xbzleY8/AILUjQZc1WEfZIZc0zMmk1DuslhY23pzdqEvWzVOXF
         bDjyrdHTqeN1IBnYrE86ALSpQAVm+ZpVg3w0JarSGyxcwDWgZAbJn7iR5JhMZU6feWBN
         FLeqFP8TwfH9K3Lj5YM6Q70wAg/va/uolgu2Iw5ylEz/szJBUuLMUPw4TZyXUl6dLsJt
         kZGmUoF6Edl7Iey1OLhE5AkM1q48Nmtux44WSsiX6y00exo8S1w0YqNYa7EybRX2SmMZ
         /xtg==
X-Gm-Message-State: AB4q+uFog+FOSmYvVp17GyMkOQdgm+sOFgtNHxZrduc5/q2OdeHjFQgw
	zeh2Necf8SaKWijKRwQTXl7o4QIKxCD58iLXkREImdGASAjFn4pUXfzH
X-Gm-Gg: AZFdTZdCcXeohKLM2Sk6+WIGYxm9LMbW06IFqHny3ThYqnvOfjjfxl/AWaFqyJZUJVE
	t6oibyPAG7DGMTdUZVG3RJNeXJeBeVj5VTgTYzLUqce6dnCjCNkrs3+F/LgKXdagJWggwFFIOxf
	atfnAUvd3x7huxV4V/lJsf7W5XSh3+aMuOzHXTjTibHqLyQqJkbUVHMro0ELkVSyC/lNcUrR1+O
	xvf+jx1jZDBKfeKjhKc0/8YPRJcEtEpCJ/sjiumOVOmiRK1lf2YL/13I3rjk8yIn01PIGVtjo7+
	srgsbQiIvLraSf57MFPiyUQtLG4dtarRjOxKgBbIB2R3xIXHU9/L/MMVgqPNw8LUPpSYL7Co3FD
	TBoKR2ndt2x35A9lLswU0YaQUm/VkYrnMtOuqqvxU8Oe/WhMX2Z7hriWPJnKmPetmVWcBGQhWKn
	nVE85KUV9Aj+JWuWqoqGyl+iJBBFSH0ePmm3rxNIF+Pf+9Do6lratedY8+zkgk6H7XQ8UdDbHlm
	Vh5LCtkd+0cdRurqwHj6xV2MPlYcdyLJVbDzapg6w/u+I1GmB16sp4VH7tr0krqot0vikXGqPQE
	VueVRGqB58lk+1bKthQ9Qlu0lu0X+R9S2CDmRrEegezS6ttDh9a92str58JWrlsZod7X
X-Received: by 2002:a17:90b:1802:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b86f6bab12mr4496165a91.25.1796867138886;
        Wed, 09 Dec 2026 17:45:38 -0800 (PST)
Received: from xiaolei-VMware-Virtual-Platform ([219.142.21.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0558638sm882170a91.11.2026.12.09.17.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:45:38 -0800 (PST)
From: "Xiaolei Wang (Kaihong)" <xiaoleiwangxiaolei@gmail.com>
To: petr.pavlu@suse.com,
	samitolvanen@google.com,
	atomlin@atomlin.com,
	akpm@linux-foundation.org,
	da.gomez@samsung.com,
	zenghui.yu@linux.dev,
	shashank.mahadasyam@sony.com,
	yujiacheng3@huawei.com,
	wangxiaolei01@kaihong.com
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] params: reject command-line values for parameters without a setter
Date: Thu, 10 Dec 2026 09:45:22 +0800
Message-ID: <20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Xiaolei Wang <wangxiaolei01@kaihong.com>

parse_one() calls kp->ops->set() whenever a value is supplied on the
command line, assuming every kernel_param_ops has a setter. The API
allows .set to be absent: a parameter registered read-only through
module_param_cb() with an ops that implements only .get is legal, and
the sysfs store path checks for it and returns -EPERM. parse_one()
does not, so the same parameter is rejected cleanly on a sysfs write
but dereferences a NULL function pointer when it is given as
"name=value" instead. Both the boot path and the module load path go
through parse_args(), so the missing check is reachable from either:

 Unable to handle kernel NULL pointer dereference at virtual address
   ESR = 0x0000000086000004
   EC = 0x21: IABT (current EL), IL = 32 bits
   FSC = 0x04: level 0 translation fault
 Internal error: Oops: 0000000086000004 [#1]  SMP
 Modules linked in: dmatest(+) [last unloaded: dmatest]
 CPU: 3 UID: 0 PID: 1769 Comm: insmod
   Tainted: G    B            N  7.4.0-rc6-...-dirty #18 PREEMPT_{RT,(full)}
 pc : 0x0
 lr : parse_args+0x454/0x5f0
 Call trace:
  0x0 (P)
  load_module+0x5078/0x5be0
  init_module_from_file+0x15c/0x180
  idempotent_init_module+0x2e0/0x578
  ...
  el0t_64_sync+0x198/0x1a0
 ---[ end trace 0000000000000000 ]---

Handle the case before the call: if the parameter has no setter,
return -EPERM as param_attr_store() does. parse_args() then reports
the parameter as invalid and the value is ignored, and load_module()
fails cleanly instead of dereferencing NULL.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 kernel/params.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/params.c b/kernel/params.c
index 8b25133fed24..d591cbd89c83 100644
--- a/kernel/params.c
+++ b/kernel/params.c
@@ -136,6 +136,8 @@ static int parse_one(char *param,
 			if (!val &&
 			    !(params[i].ops->flags & KERNEL_PARAM_OPS_FL_NOARG))
 				return -EINVAL;
+			if (!params[i].ops->set)
+				return -EPERM;
 			pr_debug("handling %s with value '%s'\n", param,
 				val ? val : "no-arg");
 			kernel_param_lock(params[i].mod);
-- 
2.34.1

