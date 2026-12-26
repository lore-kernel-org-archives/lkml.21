Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290930;
	b=pmCt8ckm0aHApF2+ML27CbGqNlegaO6G/Q4mivkcDLtGbm4ApD2fb18j0b2v/E/+9cik
	 1UelNAoRLwS7gtqbUhKQgH8Al/O4Da6nCwYGnmP8C0td6hKP+CDNmRUPJHIC/gdO4LA24
	 9CS9506b0wh2hFgwWo7cSSpVOpoFmPw9qtKTcYW5AGPGUcbLaOGay38/j7vdYInMTVPGR
	 cxWuyh/HGErKgU8jQJJccsgNuiRTAOGFeKYRpAwGi0lpvrsGOsEaAJo9JV9H4uzodJ3jB
	 fDQGmFbVnf409Pr3wKi/rWUrDKX/z0UIyKuUI4jWcZYqD9XjJKFXs0dRj5kONF40c6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290930;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3PABOxFRl2QGF9SxXy/vnMzbppFv6Lm8UdRO8Z6AZLg=;
	b=xgLgnbcNc5bt7KvMtc0+CjHST4hf1/3JXHDkrUEtyveFP6+Kn1pohiWBPYX42fXblaBj
	 Tea4BhueYwC72Sbf22+Hi7oG9vJJNTZNbSt93ukBXfAxMDHR245e/YRvKMmovpoUBFvok
	 SM2BGiJKLA/dGTbRDXPr6R5eJcQJ55r5kWuQA/h2h0WsFF0wBKrt0qgX+qeqiH7sJU1e5
	 4AexSqDnX+3IXCzQFlbX1su9oXBkZPzoiMM2hkClngSKRbGnzRQNdnALJc3KJX7+j9E+5
	 A5FTqISMKpbK+ltmSGzLsRQq1ZpLjk40jt6L3TbDVm9R82hRVQc0HGlPOULyAYsUa2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547B1606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so1540014b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:15:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290929; x=1798895729;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PABOxFRl2QGF9SxXy/vnMzbppFv6Lm8UdRO8Z6AZLg=;
        b=iOXojpNbMP2uuL+cC++fAKs6cbGzOsJpG0uqmA1es4MQ2RlT+WxG6fa10Pofq8RknK
         uneXMLCePxQp8EoVQkx4nW8eUNFHyEqkETKDZISdze18YvJrnppehCz8n7jfWvSvDy+Y
         iOZViP65520Qjpr5OkJ0FZEedIfvUJDIzblX/027YyvGL9287VjezXOMqXzz90eeuyjL
         LoA9hBCzXWvRm3kMS5gEGzc+lPbHrqy9rihUfG8sxAF91c1RXsmHng/0LBqWOTQQ6/HU
         hlxjEpcqP/CnfnjHTyRNqGLIH24EIGsY/oSbQJGRob4FCKLdKitPwqcaExgO781PdZyU
         Cn8A==
X-Forwarded-Encrypted: i=1; AL+hErGK+h8UGJZKx2L3TD7RVYe+WJV+HtmRiheGhMq8dTDj7K5gQ174/K0GDbv1f9BXoXk+9tzQ6HgF4mpt6yM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXAWpqhXWpEfuUjyLz+iiMGSio6k5MdN68Rqok1m9z1KMEmcQv
	h8pOU12PA+zPD1XYlaZP7t1wiC4c98fimHVDjfw5F96WELJ6LNZvoOGdUIM3kYipnYgt/R96xrP
	gnHa3iZ30kU4CiKdMN63rEQpACohGsAC6wqnkiHXNRcxCfOPMTH2qI1hbVPk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10cc:b0:588:9171:c770 with SMTP id
 5614622812f47-5899dccf411mr12204140b6e.34.1798290929474; Sat, 26 Dec 2026
 05:15:29 -0800 (PST)
Date: Sat, 26 Dec 2026 05:15:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2fbdf1.61d2ff64.2be1a.0016.GAE@google.com>
Subject: [syzbot] [net?] KMSAN: uninit-value in flow_classify
From: syzbot <syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	jhs@mojatatu.com, jiri@resnulli.us, kaber@trash.net, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11f3dfd9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=44dcc26838d949d8
dashboard link: https://syzkaller.appspot.com/bug?extid=433fcdf30a7bbd08fe2f
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d1bb38f5f2a5/disk-c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1807e5164e4d/vmlinux-c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/628bc3314b60/bzImage-c912c0c9.xz

The issue was bisected by AI to:

commit 9ec138101f8a79007bc571174976a7814ed616f8
Author: Patrick McHardy <kaber@trash.net>
Date:   Wed Feb 6 00:21:04 2008 +0000

    [NET_SCHED]: cls_flow: support classification based on VLAN tag

reasoning:      https://syzkaller.appspot.com/ai_job?id=07615e96-3a31-4989-87ba-b9a5667229ac

AI-generated root cause summary:
`__vlan_get_tag()` in `include/linux/if_vlan.h` casts `skb->data` to `struct
vlan_ethhdr *` via `skb_vlan_eth_hdr()` and reads `h_vlan_proto` (offset 12) and
`h_vlan_TCI` (offset 14) without checking that `skb_headlen(skb)` covers those
bytes. When a TC `cls_flow` filter with `FLOW_KEY_VLAN_TAG` classifies an
ingress packet on a device without `NETIF_F_HW_VLAN_CTAG_TX` (such as
`loopback`), `flow_get_vlan_tag()` calls `vlan_get_tag()` -> `__vlan_get_tag()`
even though `skb->data` has already been pulled past the Ethernet header and the
remaining linear payload may be shorter than 16 bytes. As a result,
`__vlan_get_tag()` reads uninitialized bytes from the `sk_buff` linear tailroom
allocated by `kmalloc_reserve()`, triggering the KMSAN uninit-value report.
Additionally, if `skb_headlen(skb) == 14`, a sender can place
`ETH_P_8021Q`/`ETH_P_8021AD` at bytes 12..13 to deterministically read 2
uninitialized bytes as `h_vlan_TCI` into `cls_flow`'s classification key.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=433fcdf30a7bbd08fe2f

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9ec138101f8a ("[NET_SCHED]: cls_flow: support classification based on VLAN tag")

=====================================================
BUG: KMSAN: uninit-value in __vlan_get_tag include/linux/if_vlan.h:567 [inline]
BUG: KMSAN: uninit-value in vlan_get_tag include/linux/if_vlan.h:605 [inline]
BUG: KMSAN: uninit-value in flow_get_vlan_tag net/sched/cls_flow.c:236 [inline]
BUG: KMSAN: uninit-value in flow_key_get net/sched/cls_flow.c:282 [inline]
BUG: KMSAN: uninit-value in flow_classify+0x1b5c/0x2ed0 net/sched/cls_flow.c:326
 __vlan_get_tag include/linux/if_vlan.h:567 [inline]
 vlan_get_tag include/linux/if_vlan.h:605 [inline]
 flow_get_vlan_tag net/sched/cls_flow.c:236 [inline]
 flow_key_get net/sched/cls_flow.c:282 [inline]
 flow_classify+0x1b5c/0x2ed0 net/sched/cls_flow.c:326
 tc_classify include/net/tc_wrapper.h:198 [inline]
 __tcf_classify net/sched/cls_api.c:1779 [inline]
 tcf_classify+0x866/0x1d30 net/sched/cls_api.c:1875
 tc_run+0x488/0x7c0 net/core/dev.c:4637
 sch_handle_ingress net/core/dev.c:4712 [inline]
 __netif_receive_skb_core+0x1d84/0x4f10 net/core/dev.c:6300
 __netif_receive_skb_one_core net/core/dev.c:6455 [inline]
 __netif_receive_skb net/core/dev.c:6570 [inline]
 process_backlog+0x50c/0x14f0 net/core/dev.c:6921
 __napi_poll+0xd8/0x900 net/core/dev.c:8022
 napi_poll net/core/dev.c:8085 [inline]
 net_rx_action+0x71a/0x1940 net/core/dev.c:8242
 handle_softirqs+0x1ac/0x7b0 kernel/softirq.c:669
 __do_softirq+0x14/0x1b kernel/softirq.c:703
 do_softirq+0x59/0x90 kernel/softirq.c:569
 __local_bh_enable_ip+0xa4/0xb0 kernel/softirq.c:473
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 rcu_read_unlock_bh include/linux/rcupdate.h:923 [inline]
 __dev_queue_xmit+0x3edc/0x5b50 net/core/dev.c:5139
 dev_queue_xmit include/linux/netdevice.h:3485 [inline]
 packet_xmit+0x8f/0x710 net/packet/af_packet.c:277
 packet_snd net/packet/af_packet.c:3179 [inline]
 packet_sendmsg+0x9358/0xa3d0 net/packet/af_packet.c:3211
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x958/0x9f0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0x130/0x200 net/socket.c:2284
 x64_sys_call+0x29b3/0x3350 arch/x86/include/generated/asm/syscalls_64.h:45
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4735 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_node_noprof+0x77a/0x10f0 mm/slub.c:5105
 kmalloc_reserve net/core/skbuff.c:616 [inline]
 __alloc_skb+0x760/0x1240 net/core/skbuff.c:716
 alloc_skb include/linux/skbuff.h:1391 [inline]
 alloc_skb_with_frags+0xca/0xb40 net/core/skbuff.c:6971
 sock_alloc_send_pskb+0xf79/0x1100 net/core/sock.c:3101
 packet_alloc_skb net/packet/af_packet.c:3025 [inline]
 packet_snd net/packet/af_packet.c:3119 [inline]
 packet_sendmsg+0x757c/0xa3d0 net/packet/af_packet.c:3211
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x958/0x9f0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0x130/0x200 net/socket.c:2284
 x64_sys_call+0x29b3/0x3350 arch/x86/include/generated/asm/syscalls_64.h:45
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

CPU: 1 UID: 0 PID: 9362 Comm: syz.3.919 Tainted: G             L      syzkaller #0 PREEMPT(lazy) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
