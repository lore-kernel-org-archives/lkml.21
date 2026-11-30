Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062303;
	b=mA9g4P03UyB/5DvxrSzdseizqIxTOzeRWC6hTgplr8ksJM8YozhJEmj9RKXquqRbSlFQ
	 gyB3cInO9vjt7KtrSXcicBxow0xlINt5RW2CLERYtAVh5sxJFsT1Cs0bh5smNljXHuUax
	 Hxw44xs1gRjj3dmJRsnu1Q7VQX0p5BQHtY+k9W0eN3EzFA77YtfB6zY9uGLPLUOEm3LYw
	 EN9Ze61erQvMZ0mWJhSBX9pV4Hq320BEwiAsQghhUG35WvD0tV7ypQdiW7SLp8CGSzy+2
	 SqsiS3rHzRcqw07RxsvoQrCPENXjJBCjc1xGvO9r7M9NI54vPRRF8QVpyNqm0oDhAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=cX0cK3QDdNbjukTAAoGnZ252cv88j4T0zP9IQcz950s=;
	b=qX8Frbl0IDnHXcvGwy/Koow2cm3umeJ1HC7xuHSZdppV4ROB+4AkgI2JIeJfZ7YgvoAl
	 erSBOXjaAlwzdg3r8i41U5vmxo8Ez7ks3W4S9sVVqNG535gg7QDAJSyY/fVQbrYVveBFD
	 eyBK4HkJ6Zst/3xzbheylZDjZ1uSSGH1WdOO4+dUPNrhLd9ME2lWyl67K6RT9rw76SInB
	 LG4b+uHkxW2G9yMfHARd0Di8P1aQOkn44g9YxoKMNNHvchbBrfSpnz9Hr8Dlw5AQI8VYP
	 7aR5aDfHmXTF/vcIOohniaxDTGYuC/UatXGHtWibnr5kHkF1KP/2Xwdu7hUJYGcykUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF4606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86320da67fdso11910630a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:11:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062302; x=1796667102;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cX0cK3QDdNbjukTAAoGnZ252cv88j4T0zP9IQcz950s=;
        b=ofMLZ4J5lHNHhNxmG6igTatEzN/PdSkl0eROFHkTfayIoW189JGw3rVO+gEolEv4ax
         Uhjp25XAwpK1O9x7TlAxUty2KGhfdfXkRDRftlLQ/lE4wLKMahZlI1AXJt0gWBofqemm
         eBuckHcF4Pn03T6LBr5Xysos53siII+H6yNPwaxoVMor6u/ICZOjnKD8RJ+gKHiCuxWz
         08S1Ao791oIyZV04KvvsWIlS0eB8C+lMY5x0HCjyQEFRjCHAbAkB+Urc3VfPzq8oRY/N
         3sEqfFHQZTk/PclqV+MXXS1/MXkSDDPd4XpTTdXxECpS7r7VyDCEt1qmfTNAcZFd0pNg
         HWrQ==
X-Forwarded-Encrypted: i=1; AL+hErG2kgeSNMFdyx4iyZxR/GNB2WbkimtgxSTkrDeHS/ELjBvL0hfFiB6oIKt0n2vyE6seHMMDw+GmWUVxU4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2Q+HTRs2bvsDx5uDfIupB4oErzto/fJLqn5OYdhIFWpywNIf/
	b7LezxF0kobCeJ/+j0+0CCDT8GoxVgsHddWZ649NECklKQZlE0epeMeIztCZThf9gW12xQjl0h4
	BIfKb/MTB2aMxyD2wPMnIKcIe+2Tgi7VHPv0jgcz6W06svfPpYFvqu38Y0e8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:199b:b0:4f9:bc36:fc5d with SMTP id
 5614622812f47-57a0ab2f5eemr39891828b6e.35.1796062302017; Mon, 30 Nov 2026
 10:11:42 -0800 (PST)
Date: Mon, 30 Nov 2026 10:11:41 -0800
In-Reply-To: <20261130180937.506544-1-deaner92@yahoo.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0dbc5d.8ccee5ca.1045fd.02ef.GAE@google.com>
Subject: Re: [syzbot] [bluetooth?] WARNING in hci_conn_timeout (2)
From: syzbot <syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com>
To: deaner92@yahoo.com
Cc: deaner92@yahoo.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git master

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index 419a7e6..11ea358 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -3682,6 +3682,17 @@ static void hci_auth_complete_evt(struct hci_dev *hdev, void *data,
>  	if (!conn)
>  		goto unlock;
>  
> +	/* Authentication Complete is only defined for BR/EDR links. An LE
> +	 * link in BT_CONFIG has not taken the reference that the BT_CONFIG
> +	 * branch below drops, so letting a misbehaving controller report it
> +	 * for an LE handle makes conn->refcnt go negative.
> +	 */
> +	if (conn->type != ACL_LINK) {
> +		bt_dev_err_ratelimited(hdev, "Ignoring Authentication Complete for non-ACL handle 0x%4.4x",
> +				       __le16_to_cpu(ev->handle));
> +		goto unlock;
> +	}
> +
>  	if (!ev->status) {
>  		clear_bit(HCI_CONN_AUTH_FAILURE, conn->flags);
>  		set_bit(HCI_CONN_AUTH, conn->flags);
