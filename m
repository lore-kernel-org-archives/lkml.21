Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960477;
	b=cuOPapTJ1p/WBEqx0/zvz/BWERInZHlfjLTBN+zc/UMgtFoDogkUuhoJniy/iZeXfrTS
	 3NjCGO2S2S73ZE8vvTjSFxGZv93ivoUWUglOtf3kd+9xAkfcT87JaZsUTvFybYSYMF2G0
	 CY6PGuDgxnkOYTbgFAGSTDcQZoyczQZphDe8DsybqXpB/So/ucLh7Dsiu4lyke1DOuPWF
	 NtTit52sFcHSUUCPM7sxca3iPT8n7Z09krsa2K51d+2pM78Thmge5AJITo+NkWnWQ/sV/
	 4dNePUAac1AuFlSNCbf908o3rCRD8GGaCToej1kw1TbYOxNzTt4uZYCbsOg8EGqqREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=uh6Qrp/9rr1Y42qVJUQBFpUJ9F0Oe0WEspxIoPZ/e6Q=;
	b=QI7KC32oWIHolCddGJphj7rTgL4loeQqIFpzB3xYVYh0af0pVQ1TYnYVgoN+/V1d+Y1J
	 K/GjVGQkW2rE7efRLCqnc074Dg1AFi7NTRfk3DuxgCVj9ekIs6phSEP00WMoP3IcR7b1p
	 wmtbQH160ukGFqH2xVljSr6ISM9LaipTmtB5ZFmljyWIKVDry+lIgj07K+A9i0dCuExjQ
	 5gZ4HO9MZFwldOQsWc2go9wa9XtrLA8KnXBVUmyvkVECDBpnClPZcxBZcoB8SAmPBPuJu
	 ntPqSEoFG2ADchD6UZAGG1eCP/Nm8YpnnFB7W85LJfkAKDncsBVhYKOCxXRkO+S9fPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lkeuI7KU;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF070606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF070606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lkeuI7KU
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0d126f631so4463777b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960476; x=1797565276; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uh6Qrp/9rr1Y42qVJUQBFpUJ9F0Oe0WEspxIoPZ/e6Q=;
        b=lkeuI7KUIgiv3sdzuhco6jxijBbITjhg7JGIVHPaIa19Bfz8ssftd7jT4ZXiL03LwX
         W5E7o2vavjAQqyAdN9CqoUMJZVWrxxWObMKfl03CbDH4vBYCtWfdc5tqKmf/TBuVv2h7
         a0Bha6reZn/+Rf1Q9rtZkv4yE45vwQp1NXSpk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960476; x=1797565276;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uh6Qrp/9rr1Y42qVJUQBFpUJ9F0Oe0WEspxIoPZ/e6Q=;
        b=2GYlxknlV5AStyOf0dKy5QSbpP8uaXB1drGqL5EJl4bMJRvY5yPBSdPcDJClJaNCjE
         CSluyAS/Jsd15aBFNZcdMjAzmiz+PBtL0LG/khVaeOdbYvZX7C8loA1ttFmH9hgOLzoq
         w8wsYWHrxqs3l6iTdOV5oAM2THA1czsAzHvTi6VQrRUxqE85PN4nHRmuHBqCLOZo25lo
         pH3yEA8u+/rBVGMark0pZD6DqgDTtvXytvQJ8eH6IKjA+BmMdAepmC3S6sY2VYPay2iE
         b7/O+7xdE/HjwJQL+eUiLLyfz1UFA3N0SN3/vCHhcOYC/9rXnHI4DIf/J/8Waw1tsppE
         Y8gQ==
X-Forwarded-Encrypted: i=1; AL+hErGAlPf1cmZebpOeSW+zi7PAKx8pubQx42/gIlbs1/+Q7Yx9GQcbDtUqr1SrkCVTxZomgVFBEveYIeE/qNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yW5IsQLpqIkB+s4fvMb+D5xxo0DkiAZSQteq7/3JbtbnX+WYr
	oxGujQV8OrO6vMdu/HtOhoWyuqK5jt8HH6MsFp32nuhbbB7QPOWbNZi0aNKgaMJ56kY=
X-Gm-Gg: AZFdTZfWFsHgssBj/h7egQzON6FDtdaHBi6vx+65wlB50BRH2xMW2G4JbINDjBYrT3+
	lgILpJDKC6acaVyLktlubcyiAQVZJqwt1v27ic0zqJoCMwOQMiY2nNAQY+BPh9re96l+cLWS/jt
	jWgWmqEzpuNQD5dOf9PABpfDUDrlhKhJIQVAAJlZcLpr/cAg8ZrAdwG8IJ3/ebmbugIvGu5tf/n
	uPWxIxxN+RRh5uktA5bddo5XzbfLQZozlM5tAWJKokFQrEV7buS+Ot6lJsUUJrXdA105HFdepud
	e3WyOMwnrWFVd/55ibkSrqD9b+qgdi690RS7SnS56hTpJlHP904u9/iNA0IJSGhup0BhDlH7RMI
	PhoyLjoq0bZAwV1tu/T9W6uEWPXp3mYp2q7lVhrB4o0KcG9Wl8immjkNIQpS6ieIU7zzPGdYcqG
	+cNM3OHdJpPFLEfqMR/1/Sktk+uDsZ4bAU8qRpzRiI+CBCf/86iYTGu0/4FaN3zRC2XJNQRP2Om
	+OTv0MROCZn5meP5J+OWet/Sn9VR4yrSPvezjGnKMFVFH2YoJ7qTOVh7PRN1z3DFNfA/H+GIjfQ
	DM6eIQuPO7D+M+T+yWL18b+52Kj0uVkvrPPurUdn10fHpmvmfKiFjUbKOX3f+SsNwaJCyQA1b0Q
	XgZAMyid35E2RWhaDHRa+UV18+zOpdJdUtUF5nslpPY1PT4J2kzSarCPqGuXv1cUbkk0iKL1ZIg
	fbde+BBgYKHohJnf/wIWSzo4MVDCGQrxSaqG80jJFov0Zh/ir8ThX22BHsirbg0V6eQmfHo4YFZ
	7/SH/h0kqSEte1MIvo=
X-Received: by 2002:a05:690c:6d82:b0:8b3:7782:675d with SMTP id 00721157ae682-8b75eaf37e4mr8461077b3.47.1796960475746;
        Thu, 10 Dec 2026 19:41:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1691bsm5175457b3.41.2026.12.10.19.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:41:15 -0800 (PST)
Date: Thu, 10 Dec 2026 22:41:12 -0500
Message-ID: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] drm/log: Give each drm_log console a unique name
To: Dave Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>,
    Jocelyn Falempe <jfalempe@redhat.com>,
    Javier Martinez Canillas <javierm@redhat.com>
Cc: dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

drm_log_register() registers a console for each DRM device.
Unfortunately, all of them are called drm_log with index -1. printk then
gives each one the index of the console= option it matches, or 0 when
it's enabled by default, so with three GPUs and console=drm_log0,
/proc/consoles shows:

    drm_log0             -W- (E  Np  )
    drm_log0             -W- (E  Np  )
    drm_log0             -W- (E  Np  )

Their printing threads are all called pr/drm_log-1 as well, since
nbcon_alloc() names the thread before printk has chosen the index. As
console= goes by the name and index, it also can't enable the console
of one GPU without the others.

This gets worse with the per-console loglevel series [0]. This series
adds /sys/class/console/<name><index> for each console. With it applied,
the second and third console above each print

    sysfs: cannot create duplicate filename '/devices/virtual/console/drm_log0'

and get no directory, so there is no way to set their loglevel.

Let's fix this by giving each console a unique index.

Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/axrdlRWteFEe_aDw@pathway [1]
Fixes: f7b42442c4ac ("drm/log: Introduce a new boot logger to draw the kmsg on the screen")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/gpu/drm/clients/drm_log.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/clients/drm_log.c
index 9df4217dc322..c9f145249e8b 100644
--- a/drivers/gpu/drm/clients/drm_log.c
+++ b/drivers/gpu/drm/clients/drm_log.c
@@ -6,6 +6,7 @@
 
 #include <linux/console.h>
 #include <linux/font.h>
+#include <linux/idr.h>
 #include <linux/init.h>
 #include <linux/iosys-map.h>
 #include <linux/module.h>
@@ -29,6 +30,8 @@ static unsigned int scale;
 module_param(scale, uint, 0444);
 MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default is 0 (auto)");
 
+static DEFINE_IDA(drm_log_ida);
+
 /**
  * DOC: overview
  *
@@ -348,6 +351,7 @@ static void drm_log_client_unregister(struct drm_client_dev *client)
 	struct drm_log *dlog = client_to_drm_log(client);
 
 	unregister_console(&dlog->con);
+	ida_free(&drm_log_ida, dlog->con.index);
 
 	mutex_lock(&dlog->lock);
 	drm_log_free_scanout(client);
@@ -439,14 +443,14 @@ static void drm_log_unlock(struct console *con, unsigned long flags)
 	mutex_unlock(&dlog->lock);
 }
 
-static void drm_log_register_console(struct console *con)
+static void drm_log_register_console(struct console *con, int index)
 {
 	strscpy(con->name, "drm_log");
 	con->write_thread = drm_log_write_thread;
 	con->device_lock = drm_log_lock;
 	con->device_unlock = drm_log_unlock;
 	con->flags = CON_PRINTBUFFER | CON_NBCON;
-	con->index = -1;
+	con->index = index;
 
 	register_console(con);
 }
@@ -458,22 +462,29 @@ static void drm_log_register_console(struct console *con)
 void drm_log_register(struct drm_device *dev)
 {
 	struct drm_log *new;
+	int index;
 
 	new = kzalloc_obj(*new);
 	if (!new)
 		goto err_warn;
 
+	index = ida_alloc_max(&drm_log_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0)
+		goto err_free;
+
 	mutex_init(&new->lock);
 	if (drm_client_init(dev, &new->client, "drm_log", &drm_log_client_funcs))
-		goto err_free;
+		goto err_free_index;
 
 	drm_client_register(&new->client);
 
-	drm_log_register_console(&new->con);
+	drm_log_register_console(&new->con, index);
 
-	drm_dbg(dev, "Registered with drm log as %s\n", new->con.name);
+	drm_dbg(dev, "Registered with drm log as %s%d\n", new->con.name, new->con.index);
 	return;
 
+err_free_index:
+	ida_free(&drm_log_ida, index);
 err_free:
 	kfree(new);
 err_warn:

base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
-- 
2.56.1

