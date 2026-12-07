Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626849;
	b=LSm8aGhAiBRWzTUKkmQzjC8hzfnV2o49AgPEXaCMXjuQPR01ZlmIl8/D44YMhf/4J+Aa
	 uwqNsTZXtqHpnmN/Ri4IcV5LguxByfDWtB376WstmT1Zk6JfjfeDCyLik7I48lWvPnRg0
	 rO2E/3q2UGRQPrRKWsJW4LjbTqf+m5lup8WWaQMZEsyIsbYQXb9Hy1SsQGHiETf7HVV/1
	 8Fh0iwiGhSZQ0hEcDrg68HLdfIPK6dLixPalbD+oW54Tjlm/UiEzTJtdW799dgFHF1AM/
	 H6ymcQ6SBNo56ZC15BOdeWxmjK1oCXWNwLQgc1WDi0wnycpPMRgACr8qWKfn63d1afw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VOyybVKkfNBGonuj/qSjZ3hUggVDSwx793yGzn4Ak2Y=;
	b=bi8EDFmN6Yrdso1GRBiSC6V2kN2ie/L15igQFc8zmZ+ZqbWIYLom8XYhj5TAHIpcZVx4
	 zY0JY1sOR0kU0egBdFbl91r25iSu2EFNlzT8aLxVuzFHiWwetEIf1gRUPu2+SBsMhsx03
	 eRyN6q5ZilheUInQwR1Fr4MKT/xivEpkuIf6qfw0gUKKS7r79incSFo4R4LCoCqM3mlcj
	 KAvgHAaY4hhzRG1lb87rsV7dI4v9nwvIXXNrTYZw85k+FsJPCzL+Rx88R2nkiSeKeQ48A
	 a3LZfGoWFUafO6jpyhDlBI9Tz0HVrytLgXytJXLWvjENFntiUVdqtta1Wm4dQtXUh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds3cHgk6;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDC2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds3cHgk6
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so243146b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626848; x=1797231648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VOyybVKkfNBGonuj/qSjZ3hUggVDSwx793yGzn4Ak2Y=;
        b=ds3cHgk6F3vdB6VafPpcxXKSy5sOKcRwCOjv+Qjn3hj9NKIL38bGfFl2zypcYhRR/1
         5o06wKwioyopjYO6PTu3YaDJ2ayNQcJR9bUYc90kiG9unq3rJu28xvCgohwCXJ5m4uXl
         qWD9sLzH3GxcAoq9k/cuZ+b3KvdkJJSLs/DpHE4blq4he/I+anoMs/VjuQGHFEzumzgr
         06yL/sYrv2+PfFCys/X/MX2cWWXLa/u7dW/rPnr5BIg2pXfxbguVq8LRuLiUxyqaUREi
         gsi3Cksxr8A2RLuin25sc6Gz2GZ8A/1n86tIfbh8+aua/WgKfZx/Js5kAqOUiKX4OC7v
         16sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626848; x=1797231648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOyybVKkfNBGonuj/qSjZ3hUggVDSwx793yGzn4Ak2Y=;
        b=dwj+31FSQh5Uc5foyEjCMtbSCCBT8TsCeLCCM+gHrnZD6nKT+fr4j2+w+592xiOkD8
         08TPC0ZVC3HVTIto+nam3S1p2k/ImHLmNxJMctwCtXEpDoitWxH4Pp+fNQmVVBGBWu1m
         uCby/L95213zOteAtSVQx1k4E7CiyqTwEk5t4pzGPJNprdkerhoffMq/a0LfVdh8OA+F
         Vr0z9fJJql1Vf99y8Pf1dVFX9jW6C10Y+1NnabctYb18bsqRrzCN+2cbEavqvAxKNdiE
         SURlKp8jJMX/zmRDrvc/GebbIfJhboNoU2akvV6ZSrOfQBFF+qPj46Qy4c1Sq4tEpHrZ
         /LWg==
X-Forwarded-Encrypted: i=1; AL+hErEmRkeam/9at4/qAdF3ygipQDkdXqcP2BIYZDICrWIUd726puEI5vd328la8XR3gYqw7Sfcde4T8QIiWzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kXLFrE2VCtt/1aE3EcYuIt+8YGeaLU6DZrQgitr4N4tqmSE12
	x+FHTvtJHWDVU9xq+Puij8QJhuCbUOzy21i10p787DXP7o2Ma5AjkqUW
X-Gm-Gg: AZFdTZeyW4uB+qwRfSEeEfjG5Ryp97qt6/MrhMBKjr8h5pBv4nR2pX9xWQcxKrgPk7i
	7aasq7Ykz9Dv0UeyAa9HOUUNJloelyjEREv/vbXOl2omUIUpShk80dK7dCQCdi5SLiVhVhb0dwf
	PKyH66SwWE0TR0/LPag1O6XRjEItACTnUuGSqnWsEtIg3OrOAQbS+BS0d7DaVx/UC7EQ9wzAjmN
	QA2cFwfojd1hQ2VE2Ks0TCzji3/6VvsL1gZb+GyQSr56PE/QNzuQW7frafrh65h3WmGk1BD30u8
	9uUfDqyCFhLxyLzbdShshfR32I2vcZThuFls+d/0okDpqi1zGv2IGe/q2oUl7JAbCWSZSDArBX9
	MaNwX0Gwognvo6ud8gBg0+zHV4UOZPnkFnWgJUUs/I4OQLM6yk31tegC2cY+7xdlv63335LBrwl
	Kx5p+QR/E9dRQeyHcx6GRt2W9yvmHMqBJGrfclLHFwSN7qiOkxnp6V9EsEpHQLSb9z0dzh9o/Zn
	1cjnNQVwLqrafPPu0+l39c1LTS0kgp/9RiSAJVMZgg9dfxdLPFnASmubiyr/hD9KUfHxGlt3M8h
	YwrKPt3stSrA0d8Hh7ueIbU1E/aVS4LkhI/KiEzUxjPBBkFYHyZHvmHtWEkdrHEZ3VOQ3Grytud
	dXeriABfQ4u474GfxNlX472QKaDjhK4e5LLfdIh+jvCJIzrEm
X-Received: by 2002:a05:6a00:e05:b0:8e3:c62:3f05 with SMTP id d2e1a72fcca58-8e30c6241c4mr3429b3a.57.1796626847633;
        Sun, 06 Dec 2026 23:00:47 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e179664290sm1270459b3a.42.2026.12.06.23.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:00:47 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Adam Crosser <adam.crosser@praetorian.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gpib: protect descriptor address changes against concurrent IO
Date: Mon,  7 Dec 2026 15:00:42 +0800
Message-Id: <20261207070042.2592834-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pad_ioctl() and sad_ioctl() look up the file descriptor without
file_priv->descriptors_mutex and do not check desc->descriptor_busy.
Commit d1857f8296dc ("gpib: fix use-after-free in IO ioctl handlers")
added descriptor_busy to pin descriptors while IO handlers drop
board->big_gpib_mutex.

When IBWAIT sleeps in ibwait() after caching a gpib_status_queue pointer
and releasing board->big_gpib_mutex, a concurrent IBPAD or IBSAD on the
same handle can drop the old address reference count to zero and free
that status_queue, causing a use-after-free in wait_satisfied() or
general_ibstatus().

Hold file_priv->descriptors_mutex in pad_ioctl() and sad_ioctl(), return
-EBUSY if descriptor_busy is non-zero for a device descriptor, and finish
the new/old address refcount update (rolling back the new reference if
decrementing the old address fails) before updating desc->pad or
desc->sad.

Fixes: 9dde4559e939 ("staging: gpib: Add GPIB common core driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64 and arm64.  No physical GPIB hardware
is available; tested in x86_64 QEMU (KASAN + lockdep) using gpib_common.ko
with a virtual board and /dev/gpib0 ioctls (unpatched triggers KASAN UAF
in num_status_bytes(); patched returns -EBUSY during active IBWAIT and
passes refcount fault injection without leaks; an unrelated pre-existing
gpib0_autospoll __might_sleep warning appears in both runs).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/gpib/common/gpib_os.c | 111 ++++++++++++++++++++++++----------
 1 file changed, 79 insertions(+), 32 deletions(-)

diff --git a/drivers/gpib/common/gpib_os.c b/drivers/gpib/common/gpib_os.c
index 384800e6bf975..f0acb118147d8 100644
--- a/drivers/gpib/common/gpib_os.c
+++ b/drivers/gpib/common/gpib_os.c
@@ -1494,33 +1494,56 @@ static int pad_ioctl(struct gpib_board *board, struct gpib_file_private *file_pr
 	struct gpib_pad_ioctl cmd;
 	int retval;
 	struct gpib_descriptor *desc;
+	unsigned int old_pad;
+	bool is_board = false;
 
 	retval = copy_from_user(&cmd, (void __user *)arg, sizeof(cmd));
 	if (retval)
 		return -EFAULT;
 
+	mutex_lock(&file_priv->descriptors_mutex);
 	desc = handle_to_descriptor(file_priv, cmd.handle);
-	if (!desc)
-		return -EINVAL;
+	if (!desc) {
+		retval = -EINVAL;
+		goto out_unlock;
+	}
 
-	if (desc->is_board) {
-		retval = ibpad(board, cmd.pad);
-		if (retval < 0)
-			return retval;
-	} else {
-		retval = decrement_open_device_count(board, &board->device_list, desc->pad,
-						     desc->sad);
-		if (retval < 0)
-			return retval;
+	is_board = desc->is_board;
+	if (!is_board) {
+		if (atomic_read(&desc->descriptor_busy)) {
+			retval = -EBUSY;
+			goto out_unlock;
+		}
+		if (desc->pad != cmd.pad) {
+			old_pad = desc->pad;
+			retval = increment_open_device_count(board, &board->device_list,
+							     cmd.pad, desc->sad);
+			if (retval < 0)
+				goto out_unlock;
 
-		desc->pad = cmd.pad;
+			retval = decrement_open_device_count(board, &board->device_list,
+							     old_pad, desc->sad);
+			if (retval < 0) {
+				int rollback;
 
-		retval = increment_open_device_count(board, &board->device_list, desc->pad,
-						     desc->sad);
-		if (retval < 0)
-			return retval;
+				rollback = decrement_open_device_count(board, &board->device_list,
+								       cmd.pad, desc->sad);
+				WARN_ON_ONCE(rollback);
+				goto out_unlock;
+			}
+
+			desc->pad = cmd.pad;
+		}
 	}
 
+out_unlock:
+	mutex_unlock(&file_priv->descriptors_mutex);
+	if (retval < 0)
+		return retval;
+
+	if (is_board)
+		return ibpad(board, cmd.pad);
+
 	return 0;
 }
 
@@ -1530,32 +1553,56 @@ static int sad_ioctl(struct gpib_board *board, struct gpib_file_private *file_pr
 	struct gpib_sad_ioctl cmd;
 	int retval;
 	struct gpib_descriptor *desc;
+	int old_sad;
+	bool is_board = false;
 
 	retval = copy_from_user(&cmd, (void __user *)arg, sizeof(cmd));
 	if (retval)
 		return -EFAULT;
 
+	mutex_lock(&file_priv->descriptors_mutex);
 	desc = handle_to_descriptor(file_priv, cmd.handle);
-	if (!desc)
-		return -EINVAL;
+	if (!desc) {
+		retval = -EINVAL;
+		goto out_unlock;
+	}
 
-	if (desc->is_board) {
-		retval = ibsad(board, cmd.sad);
-		if (retval < 0)
-			return retval;
-	} else {
-		retval = decrement_open_device_count(board, &board->device_list, desc->pad,
-						     desc->sad);
-		if (retval < 0)
-			return retval;
+	is_board = desc->is_board;
+	if (!is_board) {
+		if (atomic_read(&desc->descriptor_busy)) {
+			retval = -EBUSY;
+			goto out_unlock;
+		}
+		if (desc->sad != cmd.sad) {
+			old_sad = desc->sad;
+			retval = increment_open_device_count(board, &board->device_list,
+							     desc->pad, cmd.sad);
+			if (retval < 0)
+				goto out_unlock;
 
-		desc->sad = cmd.sad;
+			retval = decrement_open_device_count(board, &board->device_list,
+							     desc->pad, old_sad);
+			if (retval < 0) {
+				int rollback;
 
-		retval = increment_open_device_count(board, &board->device_list, desc->pad,
-						     desc->sad);
-		if (retval < 0)
-			return retval;
+				rollback = decrement_open_device_count(board, &board->device_list,
+								       desc->pad, cmd.sad);
+				WARN_ON_ONCE(rollback);
+				goto out_unlock;
+			}
+
+			desc->sad = cmd.sad;
+		}
 	}
+
+out_unlock:
+	mutex_unlock(&file_priv->descriptors_mutex);
+	if (retval < 0)
+		return retval;
+
+	if (is_board)
+		return ibsad(board, cmd.sad);
+
 	return 0;
 }
 
-- 
2.34.1

