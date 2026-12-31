Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678734;
	b=oFM7T6rm1hAiADVBZAOkHqRDsuPgWldUInICjfAU1r4+/V8V6DzyEArleKwztgHg003y
	 V/dTGGEAdB3nRtx3M8YCsYcULaCUR1LjHCyfFH26tS0nTTVuZsIrtN1bCgjvbcsqz3Gyv
	 yXwORtD/Zw7WhuJP8gEDiWwJW7Fbv24JZdbc4MJhjFqF7B5C4xnhkrPxrZ+3Nmxhw/z3g
	 lqAteoFTMZALybTLjqfPwzK2uggwyPim+aMAnjE/N0++HTkwcGMgQfvZTpQPUJkUK1L9a
	 tTMv299QhEXu+/Mk2DdXeINzoLOxBqdr//hBwKSVMDBtmqUVisyrA/vQ9zobGYNla0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
	b=4RipOgZIjbJpQOTLKy9+lB3Nenk12MSj4dk1BXlnCDGnpLzbY35I1tb6Voi/4wgx83u7
	 T/pe1XOu5gwRvRIhWh+vaeQA9pGEMCEXIgos/v+qlgejDp4OhfYzs/0lf2bBPxfc8iwnZ
	 b92Pih/IlI8pPoVpyTG/fBNbbDgO9p/s3ha1lYrG67Kz5Be0uFrtXMenMjGHB2S1thzvY
	 cOA7S2DKaDyIMB67EvZnHTZdk7Fd6IyHmrQ4WxZKShuZ+FMcVrxvkyiLPDNH/7qA5XsIN
	 6Wg3xGrlZMVZaqn1ZN0OTMsDzcHiIuaHDGq41UIWiWdqffQta52iIsaEB+I+na3iORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8gUBBuP;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CCB606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CCB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8gUBBuP
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92483006dbdso79826486d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678733; x=1799283533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
        b=b8gUBBuPSILpi6YVBQKNsT0dlrfy/DIO6LT/U6GSNrWJLRnSOJEWwELLvqjGwBBhna
         rfHtOHXJL/4s/ihjDTtMra47MTNLdawLq9xsX9CnajKsdHVwbzceVK13BHpZ5/MMWqzd
         Dxg9IbPtmPTb9sck+Qqupo+lKxgrWtqfchd1LeitXxzH7nAbCuLVTol0g+kiReXChU90
         xOzDCZp25aXQIN0HBsKU8tT/CSl5wi2WdIKNB0j5AzHGM7fEi4zActu4azQFeseIX4aW
         dS8O1G+WFyb+bRBfQYIfN+RfYgYJb/b97k30xyGHjliWvRKf1tuCVijjmqfbE/aa+sil
         j8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678733; x=1799283533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bWgWBG7J4xiE4WicB0GtM+qa06TLKBKW1LsxlF0v54=;
        b=Y1bpuo1cNslznqlqb51HQ6a7Mkdw3kMOBz7SQ7rSZcC9x+i0p2kjO5flncrvu/zXbt
         VUgiI44kZJuL6AEBuWzYKSmrMNOTcpqX4kBC072CjFXG+DsFxSit5ntvRQ0qKkJc2Ziu
         KECOI3ZNxGaKQAfNAS5H1JuGX3iNCPb+4V7NAtEqM8OYnXYguC+tlMCvUD//xvU1DtGt
         YOZm/u0ufDvZ6SUCIGm+3eMoUvFXhAvN/Ct/4ZPK5wHGm5DdwmesVDTOH3rYHseNzFzz
         yOg+WhmZFoYyhziIhCAXrYPUqlSurNPF4acz1zgPx9aXnGyJD58RpidGWJs+QrJEyW/R
         P0aQ==
X-Forwarded-Encrypted: i=1; AL+hErE4EyiBBMIVvY5rzyy2t4HgLRJH7iABTITerj1rMPtMjCz/BPjktWFHm43xNHp3zVGPhrsFaVR1/DdhgzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD7KsAP0xtiuNoc3VKfqH9GzsGfh5OhJB1bXWGO0mr0lYdLczI
	F+j2kLRZlkXmAciSLB3hWiUvjGoVg7mzIojzqTIKWXhvpjwWRPu0Eo2O
X-Gm-Gg: AZFdTZeMwPpDZCnWKtcDcD3NuBQ1PntDW0lia2+tufJjTQt0lWwwGVso2UNgwm0tLRJ
	an9Sngt02KbGSQNIqnCGLR00Tq/XXaIqB+X6Xvr9fIv3ehUkgV2//qcClWs7zWiBVPrEunjv/H+
	vLImWmASkdZnZVdVNGpJQyFThgvKlSUIt1NOTekzjY+kaxcOSgBNa4/T9atZhZLHfz75OPXmjfl
	EUbVJ4Lxx0dv7ctOcy7QNgOmp3ecz9hj9l3BSZnXU2SHxUVzx5pC6urydJD4NmOL78nVRNVM3mB
	rQs4sVSjq7Eb/aqITTblBTcvgbZIah0Cod0wyRBeArnqDmSlpdLLWLFg6a+Vlf8LdEHCzXa/DbL
	464ytUkj9jYEvFvT/SyRU/1py0XHaZ4DThcs7v6bpC9pcMb7/a3dVpBnb2urCSek3c8ffVYGGZu
	76q5us0+8NmUha76rk01YP7UXNEBtkizKbt9B61Y0PoGV3DDm44tmiwTWNFrjb0h983gfL6CLHa
	wvOthcdn8zTpav+QztcFmBvV0+xjPjNViMIP734ES3hwus1UIS4xBNnZ0riFn4W3YK50kHT+lp+
	jx0/m5On41DZcUnaatUGH70JY3t83GYdB4k86ToIUfC1AGHZy8xHNRTk6BUvG2BqHKySdTq9BYx
	Q2wcshCT4Z0a+GaoKniXPjlQI0HiYntOFIMb5PUVrh/FfnIY=
X-Received: by 2002:a05:6214:4a88:b0:926:56de:3f5f with SMTP id 6a1803df08f44-92656de405emr395905116d6.29.1798678732854;
        Wed, 30 Dec 2026 16:58:52 -0800 (PST)
Received: from nagaette.mynetworksettings.com (pool-108-39-211-138.pitbpa.fios.verizon.net. [108.39.211.138])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm285674606d6.39.2026.12.30.16.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:52 -0800 (PST)
From: Zero_Chaos <sidhayn@gmail.com>
To: enghitalo@gmail.com
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] Bluetooth: hci_event: Disconnect links that complete while being aborted
Date: Wed, 30 Dec 2026 19:58:51 -0500
Message-ID: <20261231005851.3571737-1-sidhayn@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261008222616.2780570-4-enghitalo@gmail.com>
References: <20261008222616.2780570-1-enghitalo@gmail.com> <20261008222616.2780570-4-enghitalo@gmail.com>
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

Hi,

I hit this bug with LE on real hardware, reproduced it in a VM with an
emulated controller, and tested this patch there. It fixes the cases I saw
on the hardware. One similar case is left, an LE connect that runs into
conn_timeout; a change for it is below.

On real hardware: I found the bug in btmon captures of a scanner that makes
many short LE connections, on an unpatched 7.3.10 with several USB
adapters. LE Create Connection Cancel was answered with Command Disallowed
16 times, always just after a successful LE Connection Complete. The kernel
never reported or disconnected any of those 16 links. 12 were still up at
the next HCI Reset, up to 11 s later; the controller reported the end of
the other 4.

In the VM: I reproduced it with hci_vhci and btvirt, and a proxy that holds
LE Enhanced Connection Complete back until the cancel arrives. The kernels
are bluetooth-next at 0c7c851510a2, without and with your patch 3 (alone,
not the rest of the series):

                               without     patch 3      patch 3 and
                                                        change below
  L2CAP socket closed
  while connecting             left up     disconnected  disconnected
  Remove Device while
  auto-connecting              left up     disconnected  disconnected
  conn_timeout (20 s)          left up     left up       disconnected
  cancelled in time            ok          ok            ok

Each was run at least twice, always with the same result.

The timeout case: when hci_le_create_conn_sync() gets -ETIMEDOUT it calls
hci_le_connect_cancel_sync(), which sets HCI_CONN_CANCEL but no
abort_reason. So the connection takes the handle, and
create_le_conn_complete() deletes it without a disconnect.

The change below, on top of patch 3, disconnects the link in that case too.
It also removes the hci_conn_drop() for HCI_CONN_CANCEL.
create_le_conn_complete() drops the same reference, and with an earlier
version that kept the call I once got the WARN_ON(refcnt < 0) in
hci_conn_timeout().

With both changes, KASAN, lockdep and kmemleak report nothing in 12 runs
of the three cases. l2cap-tester, smp-tester, sco-tester, iso-tester and
mgmt-tester (BlueZ 5.88) give the same results as without them; "L2CAP
BR/EDR Client SSP - Success 2" and "ISO Connect - Reject" fail either way.

So the bug is confirmed on real hardware, and the fixes in the VM only: I
have not yet run a patched kernel with the real adapters. I have not tested
the rest of the series either.

Would you like to add this to a v4? I can also send it as a separate patch,
or send the reproducer.

An AI assistant assisted me with the analysis, the change, the tests and
this mail. I have read and reviewed all of it.

Thanks,
Zero_Chaos

--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6583,15 +6583,20 @@
 	 * hci_conn_failed function which is triggered by the HCI
 	 * request completion callbacks used for connecting.
 	 */
-	if (status || hci_conn_complete_set_handle(conn, handle))
+	if (status)
 		goto unlock;
 
-	/* Drop the connection if it has been aborted */
-	if (test_bit(HCI_CONN_CANCEL, conn->flags)) {
-		hci_conn_drop(conn);
+	/* A connect attempt that timed out is cancelled without an abort
+	 * reason, and create_le_conn_complete() then deletes the connection.
+	 */
+	if (test_bit(HCI_CONN_CANCEL, conn->flags) && !conn->abort_reason) {
+		hci_disconnect_unused(hdev, handle, HCI_ERROR_REMOTE_USER_TERM);
 		goto unlock;
 	}
 
+	if (hci_conn_complete_set_handle(conn, handle))
+		goto unlock;
+
 	if (conn->dst_type == ADDR_LE_DEV_PUBLIC)
 		addr_type = BDADDR_LE_PUBLIC;
 	else
