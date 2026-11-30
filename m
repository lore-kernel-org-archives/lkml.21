Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062621;
	b=MZ041NRRnBae3qfYH6NaBzVMDVDB8J3zU9ltfoNebXrjAuOGYdKdWqlNzINBpFaS7zRD
	 X1INU6YjzZUS6rmDJoSm80DdUtnGho8RthMNMUoWBi2KdyO8I4pTDwDSwWZKigM7pj083
	 yOxuoLE6K2BC09xyQyrBsnwt5rbjtoZB2CMp7OcA/pvcy2b/NlvuFUela+xVEMDQqybIZ
	 +tXXijMdW4WJ1MNmG5z8q1vkVSuJbegHupraShDHN2VHLm55J4XmGOFkJ8x7YE00QjMsP
	 zArxyOGuORDC1pNzw4MKyOMw2zLBKRR1HKb7LwVBpnx8gvokhSHHn9E46XqZwMUT7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062621;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=cX0cK3QDdNbjukTAAoGnZ252cv88j4T0zP9IQcz950s=;
	b=qlR0o8pT332rLHOwG5ofJwo2DNxLZOCdLMSbkSjgo9ami6nmSS6zfQGYc7bWNTwBwrMV
	 kc0AYsh+dvZpYbFpgu/rG7qmrDVwY58jpKWDyQ9nZN7JjjOVhnBIZxVWR91PCcmMd5Fwm
	 /6BE8p6s1L7IZcyA666AOl3oVUE33f380JtaY38BsSiuDAEZOm7oorcNlX+cE9HLFFhes
	 iOBQgWf7VA7R6LZVrJWH8i+02b4faHhmJxettKCZbG69aSrVce0vqugKWwKP0VDVqMxaT
	 lSQwMFFfNzk2m71loVWoPNgxvEtEy480606bHvqy7kL5S8H2EG9SGueYRjQveUFs17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBC1606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBC1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7044b48537dso8066817eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:17:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062620; x=1796667420;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cX0cK3QDdNbjukTAAoGnZ252cv88j4T0zP9IQcz950s=;
        b=g5QKQINxp7vjkwRa4ger3Keje3gf9KbhkHB4FdHkT02f39o0OD2eNJWomrU/TCxrD7
         Jef2FVUAzTE3hEfrqD10sjaBKs0HML4DB+SuIfeFmMk9Pitlc2o6IMSGShPKoze6rx5L
         sGpm5Nrw1uZ2abAS8uw5JO338SX8WX+Fp7D16a8FgeSW3iQIQGy4L+SkFgsOj0iMwHQb
         svCTE9njYxwKZ4FJ3mNO5dcVK5EbcWLXN8Ik+baj8yQRRXl3qcgV/gRx+EaqMltOxM8r
         9ulS8giROsG/ymSdjGottfZHziOn0IAlDdUpsZIAK2/34+YHKdHpUrACcRPuj5cyIquN
         I2Gg==
X-Forwarded-Encrypted: i=1; AL+hErFNVQzaEh741VW3Qj+/HdrY9J/f0vheWKr3nK1hI9wgR3LZENYtq7JyvP7fcdOv/8aFzdS+lAVtUwGTKlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aM/onHqKlrDXFqZyAa8cwhDPfc7w+NGTf1sLC5fIVNrl+e8T+
	5Q/rIYA3JpjAYhfu6fQmkcthC7h6V3/bcXt2eYCw6l84/H30C2hr0znKAGI5cRJn2/U5g/fW817
	Z3JBR3gsfVDNeOZ9coxyPW+Hq01FB2UoxfBlAEjoBFnFMedp5Zw9AWqqRTXM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id
 006d021491bc7-71b3f10c7f4mr28469384eaf.41.1796062620492; Mon, 30 Nov 2026
 10:17:00 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:00 -0800
In-Reply-To: <20261130181456.506572-1-deaner92@yahoo.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0dbd9c.8e3793c5.1bab8b.134f.GAE@google.com>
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
