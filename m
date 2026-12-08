Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752588;
	b=2L32J0yC8kVTOc+oDUnJ5VrNwHisgsSCoMTnOZYydV1C2Y1tZTcBrry3hIwIuYYoQJub
	 qT1tc5jFg5aWSIQkHO91SkwQCJlUkUGLtejhiPo/S6ArQHDA0lBt7nUuSCXmVw6Mtv/BT
	 yCaFh9hP1a3SjLSxfvVQ3AinqFmX5S44NZt0XtQsQoxCxOkg2LD3/h/tsnnQopphcysG4
	 pI20O2mvpbPr+lv1cknoW9ZgjGE4ZF8PZXopZwTv6YQkWGSMJNp12Qe4sGriSAGSv899O
	 Idc1K8ITUAZZTCMVW8gLJtz2x/QSRqaQ/UHMySRDa7lCqIG4zEBuIBbQoNQoDmZpDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
	b=wEKzqDKtzrHNJgVrdX0wQb046WYYYKMLuJzbqN7H6drMYAJvy8dCut1pSIXlXnSbhqKK
	 ByPNgmV9uCIgDQgzZ+rhwTEqVFH3jXrI0jvm3+JE6O8YCuLXraZZxUCQ6XTkYS2Q8l+I9
	 ngDx/PfY2dP5NOEEvOqyjuZo3RRi55o54CSCXawIBqbwEOOuGH2D8xY3X3PVxmk2ZK2WR
	 QTd0hMYSivIp3MSn+z/TnnDfFdpKjpYSXRNT9nZmb2qS2TgqvnDeHP+M7wWDDZQg49+5M
	 PGjntZ9x3u/gZUW3AzaNC8QWcIZP4m9bIGyGJkCUIuhr3tbzBC4400pnpbtYZ/vhJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw7zAucd;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1165B60A2630
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1165B60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw7zAucd
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b090e3c3so68309a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752587; x=1797357387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
        b=xw7zAucdIBLgCNEK0ZiP2EXrxKq7LXci9ykqtwqMZi434BCnE50dYVOwh6apW+DKD2
         dFBzlDxmABo18dK/a5Ji3ASw2sXr9YaW+nDlCOrqb6MbJQv5nzDp8V01ctGQrhvWOZba
         xIVFA2yXOk7fBVbKIBeMapl3guOOv8eLwCIES0F/OE3si3GjnFtG5KKoq9qOlnE7zHDK
         Kh9l+ZKhUglnB3l1A/fGqrN7rFHE36Jkvj9u1iwSxi5tOW7pOT/F9yqQrPQEHiQF97Ri
         pyEtS9U5Dv9pCr8PPuQt5mORjXdvLVlh0aOB0odLJpEt0hNsfmZJ85CC4o+Oo2FkyAGa
         oVXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752587; x=1797357387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
        b=CmBrOkO8aVy4bGGOEjsFvt8z8zcd7b84Fnank3zTdX4Jw/qq/AbONkMDj2HnXUlxKC
         aFU34P76/C/h/7ojU4SqHusxQQNrz/740AUpKPsxOqyicUUxu5ySmzuzzN40jy4swoe4
         1DvQCDhjao9b3FY58OGkqhOIaCZ8FbPL4setThTce4AEpp7hITKdurytQmi8fSBNGG0B
         rpqZBo9F0GwMMxPPxh021uH0r6VDqfbLpTycUM0a5Q+QJuILDLnBXsAq1DpnAybfchM+
         2x4Tvc1aHb1WEQWDNniX4cPzdWlrTfykRL5GC2VWNMQA5sf9g6I4Doqiso57b4jB3iEp
         dKlA==
X-Forwarded-Encrypted: i=1; AL+hErGYeq6voMYbEsq/CO1+2hmJGlQOfiWcewO6VPU15s52dGjUuY7GOoyItEWf52q7/blPpVfy5ZSWpCX0Daw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DRcGCl/9xf9glzrvPNvF+jSN5LdXDRahA3DgaYqH+PMg0Oii7
	WLH4TG869OXvr+AzXfmYdylKIL3POvYYxjVe+Su4qJ4qqDqzIm9EcO3q
X-Gm-Gg: AZFdTZfIrySrrhDuE8H9cpwGxMIa7fArYtMgXmpymbznF3/IKSZWuLGMRRM5TTVRpls
	kLSUyTHFYsNvkQxMYTJzxCX0Q7tER5x9mCzKqS0GWCsNmVhd36/2riELGQYUumncyvTvSASWIQi
	5n0LY97AoEzUov9hW6BU78XntQ+crppr0fkRx/tg1cNohjikY7U5HlSUpDRbvXnR1Zg/xzrxQUh
	JNHdEjXrvjNHPHTC6ypL8by8lKyeg5xexfhpD8HK9yOb6dtI0a97kXguHcDzaZ8Qg5GFsemJfO7
	no7qw+fNY8FmqpcaKSmZaZAnPIOwdWTcj9SpE6vawzVWuJTcUlRU+Dbv2ZJbwpy7vmEYIZRwhVR
	DERzlaLqInKFRfvo7+L+S4EExqPETEK5mAlFaawf8aSYiPG9w6MCzAwNI1qE3NKJ2T9G65qsTCc
	rdyAd34MLs3TfeJwgCFGZGouOUHygM+A7EgfnHlM1ZDAleoRmU/+MCNqLGMfhO5H8vHe8MgJfDO
	cL+Uz+6iB9BDVWuD8AzgVtFSZrZYgUppU0tAmE704h06ZgHdk/2P0u1jZ8XOqIDV8a4bExl2LwO
	Os6bpWiJQ97oTNPYLVqDjcFiGaWZ1WN52T9fN+uwK2m+znFbxu6sYBU4Mc1WhYGfsbK5KwUQS9U
	b5TXFr3Rpz4THD9DDs85KrpzE1h2454mxUxaQmadlhJVubq2sEUXBtWDulhjCbKnCAQlLyWWn2w
	Bu4Fj4oIaJ01YiDzshG6zpgDaEFQoRkKedJ4uIoOK096HFuK4rDLYLqgM=
X-Received: by 2002:a05:6830:2e06:b0:862:a48e:24db with SMTP id 46e09a7af769-8643c544448mr45389a34.18.1796752587136;
        Tue, 08 Dec 2026 09:56:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:13 -0700
Subject: [PATCH 7/7] serial: core: submit framed messages with io_uring
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-7-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow the framed transmit operation to be submitted with
IORING_OP_URING_CMD. The command uses TIOCSERWRITEMSG as its cmd_op,
takes the same serial_ioc_message pointer in sqe->addr, and returns the
ioctl result through the CQE.

Reject unused SQE fields, apply TOSTOP job control on the nonblocking
issue, then return EAGAIN so that io_uring reissues the command from an
io-wq worker. The worker runs the ioctl path directly: it shares the
submitter's address space, and cancellation or ring teardown interrupts it
as a signal would. As with the ioctl, an interrupted message stops before
its next frame and reports the progress already made. The CQE carries
EINTR instead of a restart code.

As with IORING_OP_WRITE to a TTY, TOSTOP does not stop a request from a
background process group when it is forced into io-wq with IOSQE_ASYNC or
submitted through SQPOLL, because those threads block job-control signals.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 39 +++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/serial.h      |  3 +++
 2 files changed, 42 insertions(+)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 3098a70855e7..1662da3032f1 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -17,6 +17,9 @@
 #include <linux/ctype.h>
 #include <linux/gpio/consumer.h>
 #include <linux/hrtimer.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/pm_runtime.h>
@@ -1628,6 +1631,39 @@ static int uart_write_framed_message(struct tty_struct *tty,
 	return ret;
 }
 
+#ifdef CONFIG_IO_URING
+static int uart_uring_cmd(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			  unsigned int issue_flags)
+{
+	const struct io_uring_sqe *sqe = cmd->sqe;
+	int ret;
+
+	if (cmd->cmd_op != TIOCSERWRITEMSG)
+		return -EOPNOTSUPP;
+	if (READ_ONCE(sqe->ioprio) || READ_ONCE(sqe->__pad1) ||
+	    READ_ONCE(sqe->len) || READ_ONCE(sqe->uring_cmd_flags) ||
+	    READ_ONCE(sqe->buf_index) || READ_ONCE(sqe->file_index) ||
+	    READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]))
+		return -EINVAL;
+
+	/*
+	 * Apply job control on the nonblocking issue, which normally runs in
+	 * the submitting task, then run the message from an io-wq worker.
+	 * Cancellation interrupts a running worker as a signal would.
+	 */
+	if (issue_flags & IO_URING_F_NONBLOCK) {
+		ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
+		if (ret)
+			return ret == -ERESTARTSYS ? -EINTR : ret;
+		return -EAGAIN;
+	}
+
+	ret = uart_write_framed_message(tty,
+					u64_to_user_ptr(READ_ONCE(sqe->addr)));
+	return ret == -ERESTARTSYS ? -EINTR : ret;
+}
+#endif
+
 /**
  * uart_get_lsr_info - get line status register info
  * @tty: tty associated with the UART
@@ -3324,6 +3360,9 @@ static const struct tty_operations uart_ops = {
 	.chars_in_buffer= uart_chars_in_buffer,
 	.flush_buffer	= uart_flush_buffer,
 	.ioctl		= uart_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= uart_uring_cmd,
+#endif
 	.throttle	= uart_throttle,
 	.unthrottle	= uart_unthrottle,
 	.send_xchar	= uart_send_xchar,
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index d80260883d6e..3ddbca8c4887 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -194,6 +194,9 @@ struct serial_iso7816 {
  * interface guarantee that the frame can be queued to hardware without an
  * additional idle gap between its characters.  Timing values are in
  * nanoseconds.
+ *
+ * A message can also be submitted as an IORING_OP_URING_CMD with cmd_op
+ * TIOCSERWRITEMSG and addr pointing to its struct serial_ioc_message.
  */
 #define SERIAL_MSG_ABI_VERSION	1
 

-- 
2.53.0

